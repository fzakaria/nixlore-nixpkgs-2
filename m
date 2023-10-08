From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus-open-any-terminal appears not to create relevant schemas
Date: Sun, 08 Oct 2023 17:06:33 +0000
Message-ID: <259586.c1752107159@nixpkgs.nixlore.dev>
In-Reply-To: <259586@nixpkgs.nixlore.dev>
References: <259586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259586#issuecomment-1752107159
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat apologies, you appeared knowledgeable on the schemas over at #26702.
@jtojnar's script didn't work for me directly, given the schema wasn't in the given locations for me (`./share/gsettings-schemas/*/glib-2.0/schemas` of any `nix-store --query --references "$profile"` of a nix profile).
with a bit of trial and error knowing where it got installed tho, for me it managed to run a:

```sh
env XDG_DATA_DIRS="/nix/store/clxazrcbdjf64fc2hb4fq39c7vs9ky70-python3.10-nautilus-open-any-terminal-0.4.0/share/gsettings-schemas/python3.10-nautilus-open-any-terminal-0.4.0/" gsettings set com.github.stunkymonkey.nautilus-open-any-terminal terminal wezterm
```

i guess this raises questions:

- might nixos users (e.g. at https://nixos.wiki/wiki/GNOME) be instructed to use `gsettings` in the way suggested by @jtojnar for in as far as they might be willing to put up with potential conflicts?
- might the packager consider any particular locations to provide/link schemas?
