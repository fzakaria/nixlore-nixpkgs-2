From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan disabled in chromium: Couldn't open libvulkan.so.1
Date: Thu, 16 Dec 2021 22:31:21 +0000
Message-ID: <150398.c996244209@nixpkgs.nixlore.dev>
In-Reply-To: <150398@nixpkgs.nixlore.dev>
References: <150398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150398#issuecomment-996244209
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libvulkan.so.1` seems to be relevant as it's ANGLE's Vulkan wrapper rather than the real libvulkan from the system. I only had a quick look through the source-code but it seems like we should definitely install it (but other Linux distributions don't seem to do it yet). Anyway, @robert-elles could you re-test this once #151023 is built by Hydra (maybe I can also give it a go during the weekend)?

@davidak we already install `libvulkan.so.1` for Google Chrome so it seems like there are some other issues as well. If you have time to debug/investigate that would be great (my older test system for Google Chrome lacks Vulkan support :o).
