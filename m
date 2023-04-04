From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 17:34:54 +0000
Message-ID: <223664.rc1157567488@nixpkgs.nixlore.dev>
In-Reply-To: <223664.rc1157505500@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.rc1157505500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157567488
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/main.cc b/pkgs/development/python-modules/python-imports-check-libstdcxx/main.cc
> @@ -0,0 +1,51 @@
> [...]
> +    }
> +    cv.notify_one();
> +    {
> +      std::unique_lock guard(mutex);
> +      cv.wait(guard, [&] { return processed; });
> +    }
> +
> +    worker.join();

Actually, I think I should come up with a a more reliable to ask for desired symbols. The fact that this snippet ends up asking for GLIBCXX_3.4.30 may very well be a coincidence and platform specific
