From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Sun, 12 Dec 2021 19:31:55 +0000
Message-ID: <114419.c991956850@nixpkgs.nixlore.dev>
In-Reply-To: <114419@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#issuecomment-991956850
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just redesigned the options and way the module works.

Instead of a `registerScript`, the service auto creates the registration file in the `preStart` script. Appservices/as-formats can set important registration settings with the `registrationData` option.
And I dropped the idea to merge defaults from a config file, because it was really finicky and required buggy bash scripting. But this requires a `port` to be set, which I think is actually a good idea in general, so port logic isn't hidden and can be documented.

Overall I think the changes dropped a lot unnecessary bash scripting and make it easier to configure appservices that don't have a standard format.

The changes only really affect the way the registration file is created, so updating to this version of the module should be simple, you just have to add ports to each appservice.
