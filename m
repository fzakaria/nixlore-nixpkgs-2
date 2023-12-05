From: "jozuas" <jozuas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow overriding Erlang package in Elixir
Date: Tue, 05 Dec 2023 11:35:33 +0000
Message-ID: <140888.c1840593854@nixpkgs.nixlore.dev>
In-Reply-To: <140888@nixpkgs.nixlore.dev>
References: <140888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140888#issuecomment-1840593854
X-GitHub-Login: jozuas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this not ready to be merged? CC: @nifoc @happysalada

Today I discovered that Erlang OTP 25 is effectively a hardcoded build input into Elixir, which is causing me some pains. To be more specific - https://github.com/erlef/oidcc is written against OTP26, and when used in combination with the current Elixir 1.15.7 and OTP25 build, oidcc breaks as it relies on OTP26 features like the new `base64:encode/2`.
