From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking glibc changes cause crashes due to impurities
Date: Wed, 19 Aug 2020 21:43:53 +0000
Message-ID: <95808.c676730129@nixpkgs.nixlore.dev>
In-Reply-To: <95808@nixpkgs.nixlore.dev>
References: <95808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95808#issuecomment-676730129
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Real libGL is loaded impurely, by design. I expect the problems are usually caused by that

Yeah me too. Though I have never looked into how this actually works (and I'm lacking a lot of knowledge in this area). In the end both the application and libGL should refer to the correct `glibc` version. IIRC in one of the linked issues it was mentioned that the `glibc` version from the application might get reused for libGL (which sounds plausible since libGL is also loaded by the application - though libglvnd AFAIK, but I also never looked at that). If that's what's happening ("library reuse") then I guess we cannot do anything here (as noted above).

But https://github.com/NixOS/nixpkgs/issues/95425 and https://github.com/NixOS/nixpkgs/issues/95769 aren't caused by the Mesa drivers. https://github.com/NixOS/nixpkgs/issues/95769 could be similar (differing Nixpkgs revisions for VA-API drivers and the client application) but https://github.com/NixOS/nixpkgs/issues/95425 might be a bit different (though also two differing Nixpkgs revisions, but this is obviously also a requirement to trigger this issue in the first place).

Basically I wanted to open this issue to investigate if we can somehow load a different `glibc` for a library dependency of an executable (which might not be possible, I have no idea here). If that isn't possible then I guess we cannot do anything about such issues.
