From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_rssh: init at unstable-2023-01-09
Date: Thu, 09 Mar 2023 22:13:02 +0000
Message-ID: <209962.rc1131673273@nixpkgs.nixlore.dev>
In-Reply-To: <209962.patch.3780f770398e@nixpkgs.nixlore.dev>
References: <209962@nixpkgs.nixlore.dev> <209962.patch.3780f770398e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209962#discussion_r1131673273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_rssh/default.nix b/pkgs/os-specific/linux/pam_rssh/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # How do disable specific tests?
> +  # checkFlags = [
> +  #   # Expects $USER and $SSH_AUTH_SOCK
> +  #   "--skip=lib::tests::sshagent_list_identities"
> +  #   "--skip=lib::tests::sshagent_auth"
> +  #   "--skip=lib::tests::sshagent_more_auth"
> +  #   "--skip=lib::tests::parse_user_authorized_keys"
> +  # ];

```suggestion
  checkFlags = [
    # Expects $USER and $SSH_AUTH_SOCK
    "--skip=test_sshagent_list_identities"
    "--skip=test_sshagent_auth"
    "--skip=test_sshagent_more_auth"
    "--skip=test_parse_user_authorized_keys"
  ];
```
that does not work?
