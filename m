From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman doesn't launch after login
Date: Mon, 11 Sep 2023 01:33:38 +0000
Message-ID: <254325.c1713025306@nixpkgs.nixlore.dev>
In-Reply-To: <254325@nixpkgs.nixlore.dev>
References: <254325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254325#issuecomment-1713025306
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I had different problems and in the end I wasn't able to reproduce. To describe **my** problem:  I wasn't initially able to sign in to `postman` (the desktop application). Trying to log in to `postman` through the desktop application opens a web browser tab where I'm prompted for username/password. I log in to that just fine. But, when I try to "check if I'm signed in" on the desktop app I see the below:

![image](https://github.com/NixOS/nixpkgs/assets/6321578/80b79cc6-ddb0-4e80-a34f-340896bb302e)


If I click the link where it says "If your browser hasn't opened Postman for you to sign in, [open it manually](https://identity.getpostman.com/client-auth/confirm?auth_challenge=f28486580ff4f0838d4bf3317c4aac96a1f4bf98d8922c18bee068979aea0616&auth_device=app_native&auth_device_version=10.15.0) or copy the URL" then I land on the following web page:
![image](https://github.com/NixOS/nixpkgs/assets/6321578/f8aedd6f-b603-4185-aacd-c1523c0ab63e)

Eventually the desktop application timed out of the sign-in process. I tried the sign-in process again and it worked just fine! I'm in!

![image](https://github.com/NixOS/nixpkgs/assets/6321578/92b42f2b-21d5-481d-bd78-5db0179f6074)

So, getting back to **your** issue @GetPsyched . I noticed that it crashed because `postman` couldn't find a specific file in `~/.config/Postman/proxy` (`postman-proxy-ca.crt`). Note that `postman` looks to be proxying requests through their infrastructure (ostensibly to "improve the user experience and telemetry" but almost undoubtedly will leak private information for users). You may wish to abstain from using `postman` considering this.

My recommendation to fix this problem, though, would be to try removing `~/.config/Postman` (a safe move would be to rename it to `~/.config/Postman.bkp` and allow `postman` to recreate it as needed. The application may create and populate that directory if it doesn't exist to begin with.
