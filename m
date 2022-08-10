From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Wed, 10 Aug 2022 22:55:20 +0000
Message-ID: <158605.c1211366755@nixpkgs.nixlore.dev>
In-Reply-To: <158605@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#issuecomment-1211366755
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `extraConfigFiles` for handling secrets is a pretty poor solution.
If the secret is not in a top-level option it won't work, for instance if you try
```
email:
  smtp_pass: secret
```
synapse will fail to start with this error:
```
Password reset emails are enabled on this homeserver due to a partial
'email' block. However, the following required keys are missing
    email.notif_from
```
We really need an environment file+splicing or ad hoc `_file` options.
