From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Sat, 12 Sep 2020 11:34:58 +0000
Message-ID: <97702.r487222210@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#pullrequestreview-487222210
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do we do about the merging with tmpfiles.packages? Is the merging from systemd enough for that?

That's a good question. According to `tmpfiles.d(5)`, all of the rules are concatenated by systemd before processing (after filepath based override is also processed, but it's not relevant for us). Here's an example of an experience of a not ideal conflict resolution I slightly suffer from, where the conflict is not with a package's tmpfiles, but with another NixOS' modules' rules, which is close enough I think, considering systemd's rules merging policy.

I got these two lines in my `/etc/tmpfiles/00-nixos.conf`:
```
d /var/lib/mpd/playlists 2777 mpd syncthing
d '/var/lib/mpd/playlists' - mpd syncthing - -
```
Which originate from this:
```nix
  # see https://github.com/NixOS/nixpkgs/blob/37198dda88b46d155ad9e7fdaf6bb3af18d56372/nixos/modules/services/audio/mpd.nix#L190
  services.mpd.enable = true;
```
And from a "manual" insertion of a tmpfiles rule by my self ([done here](https://gitlab.com/doronbehar/nixos-configs/blob/c7ec9c892da4ff85f297b2fcfc82b51de787a93e/mpd.nix#L75-87)).

Systemd uses my permissions instead of the module's permissions, perhaps because mine are more specific. I do get this warning in the journal of `systemd-tmpfiles-setup.service`, and during activation:
```
/etc/tmpfiles.d/00-nixos.conf:71: Duplicate line for path "/var/lib/mpd/playlists", ignoring.
```
Where `71` is the line that the NixOS module sets - meaning Nixpkgs' modules' tmpfiles rules are added _after_ the my rules from their `configuration.nix`. And thankfully, it seems that systemd uses the first line which just happens to be the user's (my) line.

To summarize, the changes look good, though I haven't tested them. I think that if we'll settle down on the current or any other design we'd agree on, and then sprint over all of our modules and convert their tmpfiles rules to `paths`, at least we'll be able to deal with conflicts between ourselves. As for dealing with conflicts with packages' rules, in the worst case we could advise people to use
```nix
  environment.etc."tmpfiles.d".<package's tmpfiles file name>.source = "/dev/null"
```
I.e disable the package's tmpfiles rules inclusion, per the [last line here](https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html#Configuration%20Directories%20and%20Precedence).
