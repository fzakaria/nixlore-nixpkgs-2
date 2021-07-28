From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Wed, 28 Jul 2021 09:08:44 +0000
Message-ID: <128889.c888146010@nixpkgs.nixlore.dev>
In-Reply-To: <128889@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#issuecomment-888146010
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rui314 ~~I tried to do this, but notice how `ld` never gets execed during `cargo build`.~~

![image](https://user-images.githubusercontent.com/10761079/127295596-13e062f8-2918-4d3e-a02b-b43973fff828.png)

gcc works if I change it to use the basename, though.

**Edit:** The messages from `cc` were just being muted by cargo build.

![image](https://user-images.githubusercontent.com/10761079/127297420-5e059415-0f05-489b-abd0-5bba2867e858.png)

So yes, checking against the basename and not the entire path seems to work.
