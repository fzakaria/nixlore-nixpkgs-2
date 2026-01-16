From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Fri, 16 Jan 2026 12:32:14 +0000
Message-ID: <216245.c3759828912@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3759828912
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest testing to double-check that the `required` control behaves as expected with Howdy. If a failure with Howdy interacts poorly with password prompts, you might need to use `requisite`.

I've tested this with my lock screen:

Control `required` or `requisite` (behaves the same):
howdy fail without password: PAM fail
howdy fail with password: PAM fail
howdy pass without password: PAM fail
howdy pass with password: PAM success

Looks like it behaves like 2FA with these two control flags. IMO it's a good default, though it might confuse users. I'll make a note of it in the howdy module.
