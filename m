From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddy: import Error during parsing: File to import not found
Date: Thu, 18 Feb 2021 12:14:29 +0000
Message-ID: <113534.c781301683@nixpkgs.nixlore.dev>
In-Reply-To: <113534@nixpkgs.nixlore.dev>
References: <113534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113534#issuecomment-781301683
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without knowing anything about `caddy` my first guess would be this: https://github.com/NixOS/nixpkgs/blob/5c53c720ff690ef82a9fe4849e7b70c104e1c82f/nixos/modules/services/web-servers/caddy.nix#L20

Is it possible this command is evaluating your `caddy` configuration? If so, the issue is that the command is being run sandboxed so has no access outside the sandbox to your file. Build time commands can be tough.
