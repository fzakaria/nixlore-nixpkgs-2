From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: use resholve not PATH
Date: Mon, 09 Jan 2023 03:25:07 +0000
Message-ID: <209620.c1375062986@nixpkgs.nixlore.dev>
In-Reply-To: <209620@nixpkgs.nixlore.dev>
References: <209620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209620#issuecomment-1375062986
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@urandom2 Have you tested out the `$call` behavior in the interactive script? At a glance I'm not sure it will work right.  If it doesn't, here's a commit with an alt approach for that one (plus the same concept applied to the other patched variables--but those aren't essential): https://github.com/abathur/nixpkgs/commit/e43e5b36c8b937ae0488a3ccb0eba8e515ff107e

Edit: ack; not reading closely enough; mine won't be right, either. The script is building up the `$call` variable statefully, and my linked commit would stomp all over that. I'll leave it as-is for now and wait for your word on whether the interactive script is finding `aaxtomp3`. The initial declaration for that one may actually need to get patched/substituted. We could also use a prelude to inject a PATH with resholve. IDK. :)
