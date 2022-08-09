From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/phosh: init
Date: Tue, 09 Aug 2022 08:52:39 +0000
Message-ID: <173108.c1209100552@nixpkgs.nixlore.dev>
In-Reply-To: <173108@nixpkgs.nixlore.dev>
References: <173108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173108#issuecomment-1209100552
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the test on my aarch64-linux pinebook-pro. The first hurdle that qemu seems to fail on big.LITTLE architecture. To workaround that, disable the little cores: `cd /sys/devices/system/cpu/; for i in cpu{0,1,2,3}; do echo 0 | sudo tee $i/online; done`. This isn't needed on ofBorg (which likely doesn't have a big.LITTLE architecture), as we observe that ofBorg is able to run qemu on aarch64.

Then when I run the test, I'm able to reproduce a failure, but it looks different to ofBorg's:

  Screenshots in `$out`
![01lockinfo](https://user-images.githubusercontent.com/61303/183607074-9f2ba9c3-655a-4450-bda8-2217ecd861a8.png)
![02unlock](https://user-images.githubusercontent.com/61303/183607080-646a7e9b-4b9d-4b0e-9823-86fb9eedba96.png)
![03launcher](https://user-images.githubusercontent.com/61303/183607085-33f7e19e-12d0-49ac-b2e7-6729988d65cc.png)

The test log showed phoc segfaulted.

I'll keep looking.
