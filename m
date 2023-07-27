From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow setuid and setgid wrappers to run in user namespaces
Date: Thu, 27 Jul 2023 19:19:07 +0000
Message-ID: <231673.rc1276727104@nixpkgs.nixlore.dev>
In-Reply-To: <231673.patch.0e4b8a05b2ed@nixpkgs.nixlore.dev>
References: <231673@nixpkgs.nixlore.dev> <231673.patch.0e4b8a05b2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231673#discussion_r1276727104
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -177,6 +178,17 @@ int main(int argc, char **argv) {
>          fprintf(stderr, "cannot readlink /proc/self/exe: %s", strerror(-self_path_size));
>      }
>  
> +    unsigned int ruid, euid, suid, rgid, egid, sgid;
> +    ASSERT(!getresuid(&ruid, &euid, &suid));

I think those asserts are really bad at communicating what happens, I'd rather have `strerror` properly.
