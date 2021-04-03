From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Sat, 03 Apr 2021 11:57:03 +0000
Message-ID: <116074.c812855327@nixpkgs.nixlore.dev>
In-Reply-To: <116074@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#issuecomment-812855327
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you, this looks like it was a lot of work to set up! I strongly urge you to reconsider this packaging method. I have used Discourse for many years, and I see they are often changing how their system works quite dramatically, so I expect this packaging method to be a lot of work to maintain.

Yes, it was a lot of work to get everything in place, but I think the most difficult parts are unlikely to change drastically. For the things that need regular upkeep, I implemented some helpers in the update script. The test should also, hopefully, be extensive enough to provide assurance when updating, at least for basic functionality and email.

> I think a simpler and more maintainable route is to use the NixOS module system to set up the Docker container provided by upstream.

While using the docker container is certainly an option, I think packaging it natively provides much more flexibility and customizability. Also, while probably a minor thing, it also runs on `aarch64`. If it turns out this is completely unmaintainable, we could switch to the container, but it would likely not be able to offer much of this module's functionality.

> I read through the code and what you are doing here is not as bad as I expected! I didn't see any mentions of Discourse plugins. Is there some mechanism for adding them that I missed?

That's great! I must admit that I completely forgot about plugins. I've added support now, via the `services.discourse.plugins` option. Thanks for the reminder!
