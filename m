From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 12 Apr 2021 19:12:32 +0000
Message-ID: <119110.c818065264@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-818065264
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're getting there :) Thanks for you efforts! (maybe we need to change something later but I think this is in a good state for now)

I think this small diff https://github.com/Izorkin/nixpkgs/commit/04517b6186df44b5170c4140b4a5f9ebbab473e3 could still be useful.

The first part means that the user gets a nice error message when forgetting to set a postgresql host and not using the local database. Instead of `cannot coerce null to a string` at a random line you get `A definition for option 'services.peertube.database.host' is not of type 'string'`. Nix is a [lazy](https://en.wikipedia.org/wiki/Lazy_evaluation) programming language so this doesn't create an error if you set the value in your configuration.

Removing lines 315, 316 and 327 creates easier to read code in my opinion. I think writing an empty file is also fine (instead of removing it like you did) and needs less code.
