From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-conduit: add turnserver settings
Date: Sun, 20 Feb 2022 22:34:25 +0000
Message-ID: <160934.r888094771@nixpkgs.nixlore.dev>
In-Reply-To: <160934@nixpkgs.nixlore.dev>
References: <160934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160934#pullrequestreview-888094771
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for your contribution. I am sorry, but I cannot accept it like this.

- First of all, we don't need to declare all upstream configuration options in the options, since they are of a freeform type (one can use arbitrary values and they will be passed down to the configuration). Therefore, any options we do provide should be added with thought and serve a specific purpose. For example, the existing options we have are either required to run Conduit at all, and/or provide a sane default value.
- Values that are optional must be made optional in the type system, otherwise users not setting them will get failures.
- Secrets should not be configured directly through Nix, since the resulting configuration will be public and readable from all processes on the system.

So, how do we proceed from here?

- Since the TURN configuration involves secrets, this is something we want to provide support for int the module.
- Every configuration option in Conduit is also read by an environment variable. For `turn_password`, it should be `CONDUIT_TURN_PASSWORD`. With this, we can offer options for secrets that don't land in the configuration file.
- We then probably also want to check the configuration for secrets and warn the user about this or something (I haven't thought all details through).
