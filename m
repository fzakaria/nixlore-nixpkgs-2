From: "EuAndreh" <EuAndreh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinx-intl: init at 2.0.1
Date: Thu, 08 Oct 2020 17:45:07 +0000
Message-ID: <99544.c705724453@nixpkgs.nixlore.dev>
In-Reply-To: <99544@nixpkgs.nixlore.dev>
References: <99544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99544#issuecomment-705724453
X-GitHub-Login: EuAndreh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ivar <notifications@github.com> writes:

> @IvarWithoutBones commented on this pull request.
>
>
>
>> +buildPythonPackage rec {
> +  pname = "sphinx-intl";
> +  version = "2.0.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1d1q0sanjp4nkfvhsxi75zf3xjyyi8nzxvl3v7l0jy9ld70nwnmj";
> +  };
> +
> +  propagatedBuildInputs = [ Babel click sphinx ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Translation support for Sphinx";
> +    homepage = "https://github.com/sphinx-doc/sphinx-intl";
> +    license = licenses.bsd2;
> +    maintainers = with lib.maintainers; [ euandreh ];
>
> `lib` is not required here, as its already in scope due to the `with stdenv.lib;` above.

👍

I've rebased again.

> ```suggestion
>     maintainers = with maintainers; [ euandreh ];
> ```
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/99544#pullrequestreview-505007301
