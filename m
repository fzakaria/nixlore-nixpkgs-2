From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx SSL stapling fails when service starts before network is online
Date: Fri, 05 Feb 2021 10:06:25 +0000
Message-ID: <112001.c773932424@nixpkgs.nixlore.dev>
In-Reply-To: <112001@nixpkgs.nixlore.dev>
References: <112001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112001#issuecomment-773932424
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 `network-online.target` does not give very strong guarantees either. It guarantees some interface has a default route but for example it does not guarantee DNS is configured...
 I am a bit afraid to enable it as it slows down bootup.   This will cause nginx to take up to 90 seconds to start up if for example you start it on a server without internet...

Having services that break permantently due to external dependencies not being reachable temporarily is just ... bad design. I wonder why nginx is broken like this? It sounds like a really weird choice of them to stop trying at all just because the responder isn't reachable once during startup...
