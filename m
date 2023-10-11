From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furnace: Change updateScript
Date: Wed, 11 Oct 2023 20:46:45 +0000
Message-ID: <260017.rc1355762557@nixpkgs.nixlore.dev>
In-Reply-To: <260017.rc1352958939@nixpkgs.nixlore.dev>
References: <260017@nixpkgs.nixlore.dev> <260017.rc1352958939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260017#discussion_r1355762557
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
> @@ -104,9 +103,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    passthru = {
> -    updateScript = gitUpdater {
> -      rev-prefix = "v";
> -    };
> +    updateScript = ./update.sh;

Does `nix-update` look at tags & their dates for finding the newest version? I skimmed the code and it seems to use https://github.com/tildearrow/furnace/releases.atom for finding versions on GitHub, which seems to include non-release development tags this upstream pushes. I'm not really interested in using these dev tags, just proper versions.

![image](https://github.com/NixOS/nixpkgs/assets/23431373/0bc24b07-7089-4ada-a763-166c5b4128c2)

[Upstream also just pushed a new dev tag](https://github.com/tildearrow/furnace/releases/tag/dev182), and using `nix-update-script` as the updater fails:
```
fatal: Not a valid object name 
Unrecognized git object type: 
Unable to checkout refs/tags/vdev182 from https://github.com/tildearrow/furnace.git.
error: boost::bad_format_string: format-string is ill-formed
Traceback (most recent call last):
  File "/nix/store/zvjy0jz412x030wy2agjwa54zjp6mzv9-nix-update-1.0.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/zvjy0jz412x030wy2agjwa54zjp6mzv9-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/__init__.py", line 287, in main
    package = update(options)
              ^^^^^^^^^^^^^^^
  File "/nix/store/zvjy0jz412x030wy2agjwa54zjp6mzv9-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/update.py", line 349, in update
    update_src_hash(opts, package.filename, package.hash)
  File "/nix/store/zvjy0jz412x030wy2agjwa54zjp6mzv9-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/update.py", line 144, in update_src_hash
    target_hash = nix_prefetch(opts, "src")
                  ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zvjy0jz412x030wy2agjwa54zjp6mzv9-nix-update-1.0.0/lib/python3.11/site-packages/nix_update/update.py", line 126, in nix_prefetch
    raise UpdateError(
nix_update.errors.UpdateError: failed to retrieve hash when trying to update furnace.src
```
