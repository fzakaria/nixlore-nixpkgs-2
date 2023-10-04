From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 18:53:50 +0000
Message-ID: <259039.rc1346322073@nixpkgs.nixlore.dev>
In-Reply-To: <259039.patch.09325d24b685@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev> <259039.patch.09325d24b685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#discussion_r1346322073
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -151,9 +151,42 @@ static int make_caps_ambient(const char *self_path) {
> [...]
> +    "TZDIR",
> +    NULL
> +};
> +
>  int main(int argc, char **argv) {
>      ASSERT(argc >= 1);
>  
> +    // Drop insecure environment variables

I'd really prefer for this comment to explicitly state that musl (unlike glibc) does not remove these variables on its own, and that they must all be removed manually because they would introduce a massive hole. This is something that really must not be inadvertedly removed when cleaning up the panic fixes. It may also be a good time to adjusd the commit title.
