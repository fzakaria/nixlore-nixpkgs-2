From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-{mainline,ea}: {1245,2945} -> {1390,3493}
Date: Sun, 02 Apr 2023 11:02:50 +0000
Message-ID: <224348.c1493299886@nixpkgs.nixlore.dev>
In-Reply-To: <224348@nixpkgs.nixlore.dev>
References: <224348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224348#issuecomment-1493299886
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a problem with using external vulkan-headers as they are missing from the early-access repo (there's another repo for early access with the vulkan-headers included).

We can use `vulkan-headers` directly from nixpkgs but they require being updated. I suggest we keep this as draft for now and I will work on updating vulkan-sdk in nixpkgs, though it requires the update to go to staging so this might take some time.

Afterwards we can also change yuzu to use QT6 instead of QT5.

Update: it seems they use a no-sdk release of vulkan-headers so we can't bump nixpkgs' to it yet. I will move yuzu-EA to this src instead: https://github.com/Kryptuq/Yuzu-Early-Access-files.

Update 2: For some reason this repo doesn't seem to work either. Another workaround for now is to use one version older for the `early-access` variant which supports a `vulkan-headers` we already have in nixpkgs.

Update 3: I still can't get it to work, I am getting this error: `Could NOT find Vulkan (missing: Vulkan_LIBRARY (found suitable version "1.3.239", minimum required is "1.3.238")`
