From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] makeWrapper to nativeBuildInputs
Date: Tue, 05 Apr 2022 14:41:40 +0000
Message-ID: <167225.c1088796064@nixpkgs.nixlore.dev>
In-Reply-To: <167225@nixpkgs.nixlore.dev>
References: <167225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167225#issuecomment-1088796064
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes and no. There are more cases which I skipped over (this was just whatever I was feeling like fixing). There are some false positives with ruby (the builder for ruby doesn't have a 'nativeBuildInputs') and some other random places where it isn't used in stdenv.mkDerivation. But since some people used let-bindings it might be brittle to only match on 'inside stdenv.mkDerivation'. It will catch most cases though.
