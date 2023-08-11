From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Fri, 11 Aug 2023 16:41:23 +0000
Message-ID: <246447.c1675076712@nixpkgs.nixlore.dev>
In-Reply-To: <246447@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#issuecomment-1675076712
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the latest package/module via overlay/disabledModules+imports and this looks great on my end. Works with or without my existing `extraSettingsFile`, which I can remove now in theory.

#### Verifying the new module effects:

New prestart entry exists
```console
$ grep ExecStart /etc/systemd/system/invidious.service
ExecStart=/nix/store/n01q5y7f6wzy1r1r3yph9lcsnp6kh212-unit-script-invidious-start/bin/invidious-start
ExecStartPre=/nix/store/saw8vnz0s3rljlv3phqbhmsgzsfdll8n-unit-script-invidious-pre-start/bin/invidious-pre-start
```

New auto-genned key exists
```console
$ wc -c /var/lib/invidious/hmac_key
21 /var/lib/invidious/hmac_key
```

New start command looks sane with existing `extraSettingsFile` on right-takes-precedence side of the merge:
```console
$ grep INVIDIOUS_CONFIG /nix/store/n01q5y7f6wzy1r1r3yph9lcsnp6kh212-unit-script-invidious-start/bin/invidious-start
export INVIDIOUS_CONFIG="$(/nix/store/i1jf9af43mf4jpnz7angp62bfndm8ksd-jq-1.6-bin/bin/jq -s ". | .[0].hmac_key = "'"'"$(cat '/var/lib/invidious/hmac_key')"'"'" | .[0] * .[1]" '/nix/store/vgm92w1lv3n0n226a2y2xbmkjjmjd79f-invidious-settings' '/etc/invidious/config.yml')"
```

And running and playback work without errors. Two thumbs up.
