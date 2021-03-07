From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sun, 07 Mar 2021 02:05:10 +0000
Message-ID: <102547.c792162017@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-792162017
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing `context.objects` to an array is excellent news! And makes a lot of sense conceptually anyway. If that is the case then I'll hold off of the `_SPA_DUP` hack for now.

Removing default modules... yes, that is currently not possible and is something that we'll probably have figure out sooner than later. I'm not sure how to go about it though. One way would be to change null values to something else when loading the JSON into the module, such as `{ _enable = true; }` and if an object has an _enable field, only write that object if the field is set to true. Not very pretty but it would probably work.
