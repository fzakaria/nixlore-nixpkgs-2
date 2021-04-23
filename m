From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] build jellyfin from source, jellyfin: 10.7.2 -> 10.7.5
Date: Fri, 23 Apr 2021 14:05:13 +0000
Message-ID: <120344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120344
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Added a "from source" build for `jellyfin` and `jellyfin-web` (this one can be reused for the `jellyfin-media-player` when the changes of the [current fork](https://github.com/NixOS/nixpkgs/blob/92c77733acdb7acb71c9201fe4d445afb2949b1a/pkgs/applications/video/jellyfin-media-player/default.nix#L38-L41) are getting upstreamed).

I played some files (with and without transcoding), added some of the available plugins and they seem to be working fine. ~~I also ran a new server with the "old" 10.5, updated that to the "from-source" 10.5 and then to the "from-source" 10.7 without any major problems (the server needed to be restarted once after the 10.5 -> 10.7 update after the db migrations had been run).~~

Due to not having any machines with `arm` i wasn't able to test the build on this architecture.

Also added an update script for both `jellyfin` and `jellyfin-web`.

I added the current jellyfin maintainers to the new `jellyfin-web` package - if that's not OK for one of you i'll remove you.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
1 package added:
jellyfin-web (init at 10.7.5)

1 package updated:
jellyfin (10.7.2 → 10.7.5)

2 packages built:
jellyfin jellyfin-web
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```bash
# NixOS
/nix/store/9cy4sbbmdr9zclca0q23sc2dk1adsxkn-jellyfin-10.7.2	  558501584
/nix/store/0dalbc9dkv855p9gdxfixp4mpxi5j7i6-jellyfin-10.7.2	  492186376 (from source)
/nix/store/91asbi4rd4inrkh05a1yrdiji6j1ziqf-jellyfin-web-10.7.2	   48892064
/nix/store/98n8137bvb75z6dqhc6qc2ifpbrkhilr-jellyfin-10.7.5	  491992656
/nix/store/lpflmvn94rnl1n160354cnrqd2p8cprp-jellyfin-web-10.7.5	   48891944

# macOS
/nix/store/spcf0i4pr3dd1jza9g6rr93kz49kihgz-jellyfin-10.7.2	  533905472
/nix/store/qy59h5zzc07v3rmqajrxanbq35kijzgw-jellyfin-10.7.2	  373582688 (from source)
/nix/store/wqkf82pnm2qnxagnbkpq20grbzj5ncp9-jellyfin-web-10.7.2	   48892216
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120344
base-commit: 42f21db6a89863742a5e0c34d9681d462f9d0a59
