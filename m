From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add `gettext` to nativeBuildInputs
Date: Fri, 16 Jun 2023 09:48:37 +0000
Message-ID: <237406.c1594418369@nixpkgs.nixlore.dev>
In-Reply-To: <237406@nixpkgs.nixlore.dev>
References: <237406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237406#issuecomment-1594418369
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks again for the feedback,

pretty confused, can confirm that it includes "hidden" perl files, never trust github search,.... .
Also the `debian/control`, includes some perl deps. but they are not shown with `apt show perl`.
but anyway, will include perl for not breaking features.
they are also used in some keybindings, eg. should be included.

with `buildInputs = [ perl ]` it looks to replaces the shebangs in `lib/byobu/include/notify_osd`.

not quite sure how to fix `lib/byobu/include/mondrian` inline use of perl.
probably by adding the path to the wrapper?! other suggestions?
