From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: 0.226 -> 0.237
Date: Sun, 21 Nov 2021 06:20:31 +0000
Message-ID: <146831.c974762634@nixpkgs.nixlore.dev>
In-Reply-To: <146831@nixpkgs.nixlore.dev>
References: <146831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146831#issuecomment-974762634
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error:
```
../../../../../src/lib/util/server_ws_impl.hpp:364:74: error: 'using element_type = class asio::basic_stream_socket<asio::ip::tcp>' {aka 'class asio::basic_stream_socket<asio::ip::tcp>'} has no member named 'get_io_service'
  364 |    auto timer = std::make_shared<asio::system_timer>(connection->socket->get_io_service());
      |                                                      ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~
```
We're at asio v1.16, but get_io_service was removed in 1.13
https://github.com/chriskohlhoff/asio/commit/2c689adc9036441530b98b55a62856a7f0fb7d34

We have `asio_1_10` but it's broken on darwin >:(
