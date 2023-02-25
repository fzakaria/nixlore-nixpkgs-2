From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubyPackages: Add back rails
Date: Sat, 25 Feb 2023 00:41:15 +0000
Message-ID: <217866.c1444814060@nixpkgs.nixlore.dev>
In-Reply-To: <217866@nixpkgs.nixlore.dev>
References: <217866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217866#issuecomment-1444814060
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I can't entirely figure out - adding it back seems to work perfectly fine, so this does that.

I'm sorry I should have left a better comment. I removed it because Rails and CocoaPods depend on ActiveRecord, and at that time, both required a conflicting version. This caused to the Bundler resolver to hang forever, and prevent us from updating the gems. For example if CocoaPods requires AR<6, and Rails AR>7, Bundler will not find a valid version.

Anyways, I think we can add Rails again. I just wanted to mention that it is a bit brittle.

( I think the previous update broke .gpgme https://github.com/NixOS/nixpkgs/pull/216647, let's see if it is still failing )
@GrahamcOfBorg build rubyPackages.gpgme
