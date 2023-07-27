From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow setuid and setgid wrappers to run in user namespaces
Date: Thu, 27 Jul 2023 19:29:24 +0000
Message-ID: <231673.rc1276736891@nixpkgs.nixlore.dev>
In-Reply-To: <231673.patch.0e4b8a05b2ed@nixpkgs.nixlore.dev>
References: <231673@nixpkgs.nixlore.dev> <231673.patch.0e4b8a05b2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231673#discussion_r1276736891
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -189,15 +201,17 @@ int main(int argc, char **argv) {
> [...]
> +    // We don't check that if we did not benefit from the set[ug]id bit, as
> +    // can be the case in nosuid mounts or user namespaces.
>      struct stat st;
>      ASSERT(lstat(self_path, &st) != -1);
>  
> -    ASSERT(!(st.st_mode & S_ISUID) || (st.st_uid == geteuid()));
> -    ASSERT(!(st.st_mode & S_ISGID) || (st.st_gid == getegid()));
> +    ASSERT(!((st.st_mode & S_ISUID) && !no_suid) || (st.st_uid == geteuid()));

Add a comment saying, this expresses:

```suggestion
   // if the binary is SUID and this is a privilege escalation, then the file's UID has to match the effective one (`egid`)
   ASSERT(!((st.st_mode & S_ISUID) && !didnt_suid) || (st.st_uid == euid));
```
