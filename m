From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow setuid and setgid wrappers to run in user namespaces
Date: Fri, 14 Jul 2023 14:18:56 +0000
Message-ID: <231673.rc1263793162@nixpkgs.nixlore.dev>
In-Reply-To: <231673.patch.0e4b8a05b2ed@nixpkgs.nixlore.dev>
References: <231673@nixpkgs.nixlore.dev> <231673.patch.0e4b8a05b2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231673#discussion_r1263793162
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -189,15 +201,17 @@ int main(int argc, char **argv) {
> [...]
> -    // is, our effective uid/gid should match the uid/gid of
> -    // `self_path'.
> +    // If we got privileges with the fs set[ug]id bit, check that the privilege we
> +    // got matches the one one we expected, ie that our effective uid/gid
> +    // matches the uid/gid of `self_path`. This ensures that we were executed as
> +    // `self_path', and not, say, as some other setuid program.
> +    // We don't check that if we did not benefit from the set[ug]id bit, as
> +    // can be can be the case in nosuid mounts or user namespaces.

```suggestion
    // can be the case in nosuid mounts or user namespaces.
```
