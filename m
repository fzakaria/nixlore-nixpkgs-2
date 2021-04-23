From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.nsd.keys` is broken
Date: Fri, 23 Apr 2021 15:45:47 +0000
Message-ID: <118140.c825747592@nixpkgs.nixlore.dev>
In-Reply-To: <118140@nixpkgs.nixlore.dev>
References: <118140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118140#issuecomment-825747592
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also hit this bug. An extra complication is that when using nixops' `deployment.keys` to prevent the secrets from entering the nix store, the file source `/run/keys/...` can never be readable by the builder (i.e. my workstation), as it would only exist on the deployment target.

I think the configtest should be skipable or phony keys generated to make it work during build-time (there is a slight advantage of being notified about errors before the deploy, but in my use-case it's not too important)
