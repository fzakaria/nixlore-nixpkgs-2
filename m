From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Vulkan 1.3.259 bullshittery
Date: Sat, 29 Jul 2023 06:25:58 +0000
Message-ID: <245954.c1656573989@nixpkgs.nixlore.dev>
In-Reply-To: <245954@nixpkgs.nixlore.dev>
References: <245954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245954#issuecomment-1656573989
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should probably elaborate on what we're dealing with here.

The facts are:
- we have applications that require new Vulkan features
- the SDK components (VVL, VEL, Vulkan-Tools, etc) generally require older Vulkan and will not build with newer versions, as they autogenerate code from the XML spec and then don't handle it correctly

So our options are basically:
- stick to SDK releases and hold back application updates
- don't stick to SDK releases and risk some breakage on the development tooling
- ship two separate sets of support libraries

I personally think #2 is currently the preferable option, because #1 and #3 add a lot of maintenance overhead.
