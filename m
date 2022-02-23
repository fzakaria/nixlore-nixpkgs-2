From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Wed, 23 Feb 2022 08:25:58 +0000
Message-ID: <157907.c1048542963@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#issuecomment-1048542963
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did a comprehensive review of my steam library on https://github.com/NixOS/nixpkgs/commit/f81fd936373c3e32253782bbf7d38de14dfe8ce6. This mostly means I checked whether the games would load at least up to the main menu. I'm on nvidia graphics, incidentally.

The most notable trend is that most proton games fail without `PROTON_USE_WINED3D=1`. The majority of them give the same error message:
```
terminate called after throwing an instance of 'dxvk::DxvkError'

abnormal program termination
```
From this, and the fact that several of these games are rated platinum on ProtonDB, it seems likely that there's still something wrong with the vulkan stack inside the FHS environment. (`vkcube` runs fine on the host system.)
