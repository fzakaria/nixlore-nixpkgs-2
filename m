From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp3: 0.11.0 -> 0.12.0
Date: Sat, 29 Apr 2023 20:13:00 +0000
Message-ID: <228884.c1528863811@nixpkgs.nixlore.dev>
In-Reply-To: <228884@nixpkgs.nixlore.dev>
References: <228884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228884#issuecomment-1528863811
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes `ngtcp2` to fail on linux x86_64:

```
/build/source/examples/server.cc: In member function 'int Stream::start_response(nghttp3_conn*)':
/build/source/examples/server.cc:507:19: error: 'nghttp3_conn_set_stream_priority' was not declared in this scope; did you mean 'nghttp3_conn_get_stream_priority'?
  507 |     if (auto rv = nghttp3_conn_set_stream_priority(httpconn, stream_id, &pri);
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                   nghttp3_conn_get_stream_priority
```
