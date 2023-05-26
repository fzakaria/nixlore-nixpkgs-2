From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apko: 0.4.0 -> 0.8.0
Date: Fri, 26 May 2023 07:45:06 +0000
Message-ID: <228007.c1563953019@nixpkgs.nixlore.dev>
In-Reply-To: <228007@nixpkgs.nixlore.dev>
References: <228007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228007#issuecomment-1563953019
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you see this in _many_ cases it means the build fails:

![](https://github.com/NixOS/nixpkgs/assets/20080233/fa75e290-a4f3-4770-b537-a421fc1174eb)

We don't run tests in `preInstallCheck` so dropping that line won't work. I don't write go but I imagine you can search `_test.go` in Nixpkgs for examples on how we skip specific tests.

[The error trace here](https://github.com/NixOS/nixpkgs/pull/228007/checks?check_run_id=13779232274) will tell you what is failing:

![](https://github.com/NixOS/nixpkgs/assets/20080233/218a9cbf-5cc0-4b82-b979-0013864313a4)

And you can get a full log in "View more details on OfBorg":

![](https://github.com/NixOS/nixpkgs/assets/20080233/8164958b-dcaa-4c4e-919b-3c3c7dd75e82)


Or if you believe most tests here won't work due to the sandbox, you can use `doCheck = false;` but you need to add some comment to explain why it is needed.
