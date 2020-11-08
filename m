From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd service: Default to INFO logLevel (upstream default)
Date: Sun, 08 Nov 2020 22:48:55 +0000
Message-ID: <100255.rc519488449@nixpkgs.nixlore.dev>
In-Reply-To: <100255.rc502973449@nixpkgs.nixlore.dev>
References: <100255@nixpkgs.nixlore.dev> <100255.rc502973449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100255#discussion_r519488449
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -205,6 +210,15 @@ in
>            defined in <filename>/etc/fail2ban/action.d</filename>,
>            while filters are defined in
>            <filename>/etc/fail2ban/filter.d</filename>.
> +
> +          NixOS comes with a default <literal>sshd</literal> jail;
> +          for it to work well, you should set

@aanderse Right in the next sentence it says
```
          This module sets it to <literal>"VERBOSE"</literal> if
          not set otherwise, so enabling fail2ban can make SSH logs
          more verbose. 
```
indicating that you not have to do something unless you have otherwise set `services.openssh.logLevel`.
