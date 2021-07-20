From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapQtAppsHook broken on macOS
Date: Tue, 20 Jul 2021 23:06:11 +0000
Message-ID: <102044.c883761873@nixpkgs.nixlore.dev>
In-Reply-To: <102044@nixpkgs.nixlore.dev>
References: <102044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102044#issuecomment-883761873
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 I agree, in my testing patchelf will fail on the executable I care about wrapping (octave) anyway.  I think we need to do something different on Darwin (either wrap everything executable, or use something else like `file` to detect Mach-O executables - I'd probably lean towards just wrapping all executables for simplicity).  Does anyone know the best way to detect Darwin inside the hook?
