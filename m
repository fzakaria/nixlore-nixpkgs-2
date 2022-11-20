From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sun, 20 Nov 2022 22:14:52 +0000
Message-ID: <192285.c1321257717@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1321257717
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got it working by setting
> 
> ```
> systemd.services.pleroma.environment.RELEASE_DISTRIBUTION = "none";
> systemd.services.akkoma.environment.RELEASE_DISTRIBUTION = "none";
> ```

I assume that this makes administration of the instance via `pleroma_ctl` impossible. But explicitly setting `RELEASE_NAME` to something other than `pleroma` should allow running Pleroma and Akkoma on the same host without having to disable distribution. I’ll adjust the module accordingly.

@yayayayaka Please let me know if you run into more issues.
