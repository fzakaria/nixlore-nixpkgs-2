From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: 0.226 -> 0.237
Date: Sun, 21 Nov 2021 11:33:35 +0000
Message-ID: <146831.c974799317@nixpkgs.nixlore.dev>
In-Reply-To: <146831@nixpkgs.nixlore.dev>
References: <146831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146831#issuecomment-974799317
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Error:
>
> ```
> ../../../../../src/lib/util/server_ws_impl.hpp:364:74: error: 'using element_type = class asio::basic_stream_socket<asio::ip::tcp>' {aka 'class asio::basic_stream_socket<asio::ip::tcp>'} has no member named 'get_io_service'
>   364 |    auto timer = std::make_shared<asio::system_timer>(connection->socket->get_io_service());
>       |                                                      ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~
> ```
>
> We're at asio v1.16, but get_io_service was removed in 1.13 [chriskohlhoff/asio@2c689ad](https://github.com/chriskohlhoff/asio/commit/2c689adc9036441530b98b55a62856a7f0fb7d34)
>
> We have `asio_1_10` but it's broken on darwin >:(

MAME `master` upgrade asio to 1.20, so we can either:
- Use Clang 6.0 for now, and once 0.238 is released we can try Clang 7.0+ again.
- Backport the upgrade patches from 1.20 and see if it works.
- Wait for the 0.238.

I think I will go with just using Clang 6.0 for now since it seems the release of MAME 0.238 is really close. We can remove the Clang 6.0 override after MAME 0.238 is released.

Edit: one other option is just to use `gccStdenv` instead to force it to compile with GCC on Darwin, but I think it is better to avoid this approach if Clang works.
