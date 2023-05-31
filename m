From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv fails if Gemfile uses File.read to read ruby version from .ruby-version
Date: Wed, 31 May 2023 10:54:08 +0000
Message-ID: <181693.c1569966078@nixpkgs.nixlore.dev>
In-Reply-To: <181693@nixpkgs.nixlore.dev>
References: <181693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181693#issuecomment-1569966078
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings !

my 2 cents

- its common for projects to have .ruby-version ( rbenv etc )
- its also common for Gemfile to specify ruby version
- in nix, ruby version is specified in nix derivation

so

- when specifying .ruby-version, there is an expectation that something is going to provide the version (eg rbenv )
- when specifying ruby version in Gemfile, its more of a specification,  so if current ruby version doesnt match you simply get en error
- when specifying ruby version in nix, its not an expectation, it's a parameter for nix to build that version, so its nor requirement nor and expectation, its more like part of code.

with this in mind, I assume if there is a project where some team members use rbenv, and some team members use nix. I think it would be easier to manually maintain .ruby-version and nix env ( either remove requirement from Gemfile or have it hard coded )

as for nixpkgs to also read .ruby-version, I dont have strong preference, probably current best person to reach out is @marsam
