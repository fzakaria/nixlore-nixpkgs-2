From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow setuid and setgid wrappers to run in user namespaces
Date: Thu, 13 Jul 2023 20:12:46 +0000
Message-ID: <231673.rc1263011686@nixpkgs.nixlore.dev>
In-Reply-To: <231673.rc1262998138@nixpkgs.nixlore.dev>
References: <231673@nixpkgs.nixlore.dev> <231673.rc1262998138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231673#discussion_r1263011686
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -177,6 +178,17 @@ int main(int argc, char **argv) {
> [...]
>  
> +    unsigned int ruid, euid, suid, rgid, egid, sgid;
> +    ASSERT(!getresuid(&ruid, &euid, &suid));
> +    ASSERT(!getresgid(&rgid, &egid, &sgid));
> +
> +    // If true, then we did not benefit from setuid privilege escalation,
> +    // where the original uid is still in ruid and different from euid == suid.
> +    int no_suid = ruid == euid && euid == suid;

I added parens.
