From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piper: 0.5.1 -> 0.7
Date: Sun, 21 Aug 2022 15:44:13 +0000
Message-ID: <187758.c1221570325@nixpkgs.nixlore.dev>
In-Reply-To: <187758@nixpkgs.nixlore.dev>
References: <187758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187758#issuecomment-1221570325
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the error about new dependencies?

By the way `flake8` should not be needed, it is just for linting the code but the project is missing `required: false` kwarg here:

https://github.com/libratbag/piper/blob/dcec480417c601fcf9c684b2af4552e889eed8dd/meson.build#L122

They probably though `required` defaults to `false` since they are checking if it is found but it defaults to `true`:

https://mesonbuild.com/Reference-manual_functions.html#find_program
