From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pythonImportsCheckHook: restrict to propagated build inputs
Date: Mon, 02 Oct 2023 14:40:29 +0000
Message-ID: <257527.c1743147830@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527#issuecomment-1743147830
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, I could use some input about the way forward.

`pythonImportsCheck` now only assumes the propagated inputs, all is well.
The new `pythonImportsExtrasCheck` however has access to both `buildInputs` and `checkInputs`, meaning it is affected by `doCheck`, but it is not enabled/disabled by `doCheck`.

This means there will be a major footgun where `pythonImportsExtrasCheck` depends on `doCheck=true`, which can be disabled with an overlay if one for example are testing something. I think the _proper_ fix is to make `pythonImportsExtrasCheck` only know of the propagated inputs in addition to `installCheckInputs`. 

Is there any more fitting way to add build inputs to `preDistPhases`
