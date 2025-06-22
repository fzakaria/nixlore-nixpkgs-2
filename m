From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Engelsystem default values cannot be overridden
Date: Sun, 22 Jun 2025 21:27:03 +0000
Message-ID: <244360.c2994462244@nixpkgs.nixlore.dev>
In-Reply-To: <244360@nixpkgs.nixlore.dev>
References: <244360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244360#issuecomment-2994462244
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because upstream merges configs on top of each other, which works for simple types, but lists and arrays will be merged to death. Setting values to `null` to prevent them leaking in from the default configuration is utterly confusing.

https://github.com/engelsystem/engelsystem/issues/1544
