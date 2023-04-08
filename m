From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_rssh: init at unstable-2023-01-09
Date: Sat, 08 Apr 2023 06:27:45 +0000
Message-ID: <209962.rc1161071921@nixpkgs.nixlore.dev>
In-Reply-To: <209962.rc1131673273@nixpkgs.nixlore.dev>
References: <209962@nixpkgs.nixlore.dev> <209962.rc1131673273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209962#discussion_r1161071921
X-GitHub-Login: JamieMagee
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

No, I get the following error:

Details
```
error: environment variable `SSH_AUTH_SOCK` not defined
   --> src/lib.rs:198:42
    |
198 |         let mut agent = AgentClient::new(env!("SSH_AUTH_SOCK"));
    |                                          ^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `env` (in Nightly builds, run with -Z macro-backtrace for more info)

error: environment variable `SSH_AUTH_SOCK` not defined
   --> src/lib.rs:213:42
    |
213 |         let mut agent = AgentClient::new(env!("SSH_AUTH_SOCK"));
    |                                          ^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `env` (in Nightly builds, run with -Z macro-backtrace for more info)

error: environment variable `SSH_AUTH_SOCK` not defined
   --> src/lib.rs:235:42
    |
235 |         let mut agent = AgentClient::new(env!("SSH_AUTH_SOCK"));
    |                                          ^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `env` (in Nightly builds, run with -Z macro-backtrace for more info)

error: environment variable `USER` not defined
   --> src/lib.rs:252:24
    |
252 |         let username = env!("USER");
    |                        ^^^^^^^^^^^^
    |
    = note: this error originates in the macro `env` (in Nightly builds, run with -Z macro-backtrace for more info)
```
