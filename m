From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: add patch to allow 0555 permissions
Date: Tue, 01 Sep 2020 10:35:44 +0000
Message-ID: <96626.rc481041391@nixpkgs.nixlore.dev>
In-Reply-To: <96626.patch.b52dd51cfe52@nixpkgs.nixlore.dev>
References: <96626@nixpkgs.nixlore.dev> <96626.patch.b52dd51cfe52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96626#discussion_r481041391
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -33,25 +39,29 @@ stdenv.mkDerivation rec {
> [...]
> +      (
> +        let patch = fetchpatch {
> +          url = "https://github.com/linux-audit/audit-userspace/commit/d579a08bb1cde71f939c13ac6b2261052ae9f77e.patch";
> +          name = "Add-substitue-functions-for-strndupa-rawmemchr.patch";
> +          sha256 = "015bvzflg1s1k5viap30nznlpjj44a66khyc8yq0waa68qwvdlsd";
> +        };
> +        in
> +        runCommand "Add-substitue-functions-for-strndupa-rawmemchr.patch-fix-copyright-merge-conflict" { } ''

I would suggest something closer to to minimize the current and future diffs:

```suggestion
  patches = [
    # This patch allows us to use binary/directory permissions 0555 or 0550,
    # which are the default ones for the nix store.
    ./allowed-permissions.patch
  ] ++ stdenv.lib.optional stdenv.hostPlatform.isMusl [
    # TODO: Remove the musl patches when
    #         https://github.com/linux-audit/audit-userspace/pull/25
    #       is available with the next release.
    (
      let patch = fetchpatch {
        url = "https://github.com/linux-audit/audit-userspace/commit/d579a08bb1cde71f939c13ac6b2261052ae9f77e.patch";
        name = "Add-substitue-functions-for-strndupa-rawmemchr.patch";
        sha256 = "015bvzflg1s1k5viap30nznlpjj44a66khyc8yq0waa68qwvdlsd";
      };
      in
      runCommand "Add-substitue-functions-for-strndupa-rawmemchr.patch-fix-copyright-merge-conflict" { } ''
```
