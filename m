From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have MySQL and Postgress ensureDatabases include an schema file, just like initialDatabases
Date: Thu, 13 Jan 2022 12:02:33 +0000
Message-ID: <154873.c1012073287@nixpkgs.nixlore.dev>
In-Reply-To: <154873@nixpkgs.nixlore.dev>
References: <154873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154873#issuecomment-1012073287
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should create a `systemd` service instead to achieve this. What you're asking for is "bad" (according to nix philosophy). Consider you provide schema A and then activate the configuration. Now change your configuration to scheme B. What happens when you activate your configuration? Nothing good. You end up with a `configuration.nix` which doesn't resemble reality at all and if run again on another machine could result in a *very* different system.

You're asking for something practical. I understand that. But the "cost" of adding such a feature isn't great in my opinion.
