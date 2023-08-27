From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modern-cpp-kafka: init at 2023.03.07
Date: Sun, 27 Aug 2023 20:09:33 +0000
Message-ID: <251825.rc1306715684@nixpkgs.nixlore.dev>
In-Reply-To: <251825.r1597182612@nixpkgs.nixlore.dev>
References: <251825@nixpkgs.nixlore.dev> <251825.r1597182612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251825#discussion_r1306715684
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/modern-cpp-kafka/default.nix b/pkgs/development/libraries/modern-cpp-kafka/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [ boost ];
> +  propagatedBuildInputs = [ rdkafka ];
> +  testInputs = [ gtest rapidjson ];
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildPhase = ''
> +    cmake .

Calls to `cmake`, which is a configuration tool, do not belong into the buildPhase.
Do you intent to just provide the headers with this library, or do you also plan to ship compiled library files also? For only header files, you may not even need a configuration phase. But that should be handled by having `cmake` in `nativeBuildInputs` already.
