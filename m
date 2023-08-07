From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv-mobile: init at 4.6.0-16; deepin: use opencv-mobile
Date: Mon, 07 Aug 2023 18:57:43 +0000
Message-ID: <247327.c1668422874@nixpkgs.nixlore.dev>
In-Reply-To: <247327@nixpkgs.nixlore.dev>
References: <247327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247327#issuecomment-1668422874
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you see my point, though? Packaging software is a commitment to keep it updated and secure and the upstream here are themselves already 9 months behind.

Looking at the opencv-mobile project, are you sure that it's actually valuable to create a whole new package for this? The most complex part of it appears to be a patch removing RTTI. Other than that, it's a couple other minor patches and a bunch of suggested cmake options. Wouldn't it be better to take the existing `opencv` package (which is already maintained, tested on multiple platforms and can already disable many optional features) and create a "minimal" variant of it, perhaps being able to optionally apply some of the patches? Otherwise you're going it alone maintaining your own package.

Let's not repeat the whole multiple-ffmpeg-packages situation.

cc @basvandijk
