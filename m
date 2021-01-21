From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 21 Jan 2021 03:25:04 +0000
Message-ID: <109561.c764207947@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-764207947
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think this is *mostly* good now. Some thoughts:

* The key generation service adds a lot of complexity (mkMerge and the conditions), and probably won't/shouldn't be used by most people. That makes me tempted to just remove the service because both of the things it provides TLS key generation and private server key generation are unecessary:
  - You should be using a reverse proxy anyways (and disable built-in https) instead of the built-in TLS
  - You should be generating/storing your private key outside of nix (and if in the nix store, via an external tool like agenix)

* I removed old_private_keys because it adds complexity, this is a new matrix server and it's not that hard to convert your old keys and provide the path

* Right now, you can enable/disable allowing users to sign up via settings.client_api.registration_disabled. I didn't make  registration_shared_secret an option (which allows *you* to log in when registration_disabled = true, because it would share the registration secret in plain text in the store. This can always be added in via settings if someone wants it.

Any other thoughts? I'd like to reduce the complexity of this as much as possible.
