From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfr: 4.1.0 -> 4.1.1
Date: Tue, 06 Dec 2022 22:18:51 +0000
Message-ID: <201678.c1340084108@nixpkgs.nixlore.dev>
In-Reply-To: <201678@nixpkgs.nixlore.dev>
References: <201678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201678#issuecomment-1340084108
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still broken in master currently
```
$ nix build --no-link github:nixos/nixpkgs/master#openscad
error: builder for '/nix/store/wvj3pc1n79zyq9y19sy2v98bkvbpzy7n-openscad-2021.01.drv' failed with exit code 2;
       last 10 log lines:
       >                  from src/Tree.h:3,
       >                  from src/GeometryEvaluator.cc:2:
       > include/boost/bind.hpp: At global scope:
       > include/boost/bind.hpp:36: note: '#pragma message: The practice of declaring the Bind placeholders (_1, _2, ...) in the global namespace is deprecated. Please use <boost/bind/bind.hpp> + using namespace boost::placeholders, or define BOOST_BIND_GLOBAL_PLACEHOLDERS to retain the current behavior.'
       > make: *** [Makefile:3365: objects/src/RenderStatistic.o] Error 1
       > src/GeometryEvaluator.cc: In function 'void add_slice(PolySet*, const Polygon2d&, double, double, double, double, const Vector2d&, const Vector2d&)':
       > src/GeometryEvaluator.cc:797: warning: unused variable 'is_straight' [-Wunused-variable]
       >   797 |         bool is_straight = rot1==rot2 && scale1[0]==scale1[1] && scale2[0]==scale2[1];
       >       |
       > make: *** [Makefile:3457: objects/src/GeometryEvaluator.o] Error 1
       For full logs, run 'nix log /nix/store/wvj3pc1n79zyq9y19sy2v98bkvbpzy7n-openscad-2021.01.drv'.
```
```
openscad> In file included from /nix/store/ng38jjn54hqfvwrh0gsha2zskq43a2z7-cgal-4.14.2/include/CGAL/GMP/Gmpz_type.h:34,
openscad>                  from /nix/store/ng38jjn54hqfvwrh0gsha2zskq43a2z7-cgal-4.14.2/include/CGAL/Gmp_coercion_traits.h:31,
openscad>                  from /nix/store/ng38jjn54hqfvwrh0gsha2zskq43a2z7-cgal-4.14.2/include/CGAL/Gmpz.h:34,
openscad>                  from /nix/store/ng38jjn54hqfvwrh0gsha2zskq43a2z7-cgal-4.14.2/include/CGAL/Gmpq.h:26,
openscad>                  from src/cgal.h:13,
openscad>                  from src/cgalutils.h:3,
openscad>                  from src/polyset-utils.cc:9:
openscad> /nix/store/ng38jjn54hqfvwrh0gsha2zskq43a2z7-cgal-4.14.2/include/CGAL/GMP/Gmpfr_type.h: In constructor 'CGAL::Gmpfr::Gmpfr(mpfr_srcptr)':
openscad> /nix/store/ng38jjn54hqfvwrh0gsha2zskq43a2z7-cgal-4.14.2/include/CGAL/GMP/Gmpfr_type.h:208:25: error: invalid conversion from 'mpfr_srcptr' {aka 'const __mpfr_struct*'} to 'mpfr_ptr' {aka '__mpfr_struct*'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
openscad>   208 |                         mpfr_custom_get_kind(f),
openscad>       |                         ^
openscad>       |                         |
openscad>       |                         mpfr_srcptr {aka const __mpfr_struct*}
openscad> /nix/store/ng38jjn54hqfvwrh0gsha2zskq43a2z7-cgal-4.14.2/include/CGAL/GMP/Gmpfr_type.h: In constructor 'CGAL::Gmpfr::Gmpfr(mpfr_srcptr, std::float_round_style, CGAL::Gmpfr::Precision_type)':
openscad> /nix/store/ng38jjn54hqfvwrh0gsha2zskq43a2z7-cgal-4.14.2/include/CGAL/GMP/Gmpfr_type.h:225:33: error: invalid conversion from 'mpfr_srcptr' {aka 'const __mpfr_struct*'} to 'mpfr_ptr' {aka '__mpfr_struct*'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
openscad>   225 |                                 mpfr_custom_get_kind(f),
openscad>       |                                 ^
openscad>       |                                 |
openscad>       |                                 mpfr_srcptr {aka const __mpfr_struct*}
openscad> /nix/store/ng38jjn54hqfvwrh0gsha2zskq43a2z7-cgal-4.14.2/include/CGAL/GMP/Gmpfr_type.h: In constructor 'CGAL::Gmpfr::Gmpfr(mpfr_srcptr, CGAL::Gmpfr::Precision_type)':
openscad> /nix/store/ng38jjn54hqfvwrh0gsha2zskq43a2z7-cgal-4.14.2/include/CGAL/GMP/Gmpfr_type.h:246:33: error: invalid conversion from 'mpfr_srcptr' {aka 'const __mpfr_struct*'} to 'mpfr_ptr' {aka '__mpfr_struct*'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
openscad>   246 |                                 mpfr_custom_get_kind(f),
openscad>       |                                 ^
openscad>       |                                 |
openscad>       |                                 mpfr_srcptr {aka const __mpfr_struct*}
```
