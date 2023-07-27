From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow setuid and setgid wrappers to run in user namespaces
Date: Thu, 27 Jul 2023 19:20:55 +0000
Message-ID: <231673.rc1276728690@nixpkgs.nixlore.dev>
In-Reply-To: <231673.patch.0e4b8a05b2ed@nixpkgs.nixlore.dev>
References: <231673@nixpkgs.nixlore.dev> <231673.patch.0e4b8a05b2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231673#discussion_r1276728690
X-GitHub-Login: RaitoBezarius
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
> +    int no_suid = (ruid == euid) && (euid == suid);

```suggestion
    int didnt_suid = (ruid == euid) && (euid == suid);
```

no_suid feels like this is a no SUID binary when in practice "it is", the difference is that we didn't actively set the UID because we are already that UID.

So the variable name should reflect this, `possess_already_target_uid`, or whatever. This makes the code more readable to the non-expert.
