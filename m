From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oatpp: init at 1.2.0
Date: Mon, 30 Nov 2020 14:41:52 +0000
Message-ID: <105419.c735826894@nixpkgs.nixlore.dev>
In-Reply-To: <105419@nixpkgs.nixlore.dev>
References: <105419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105419#issuecomment-735826894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin:

```
 D |2020-11-30 14:38:21 1606747101058826| TEST[web::server::api::ApiControllerTest]:response:
---
HTTP/1.1 200 OK
Content-Length: 5

test3
---

 I |2020-11-30 14:38:21 1606747101059128| TEST[web::server::api::ApiControllerTest]:FINISHED - success!
 I |2020-11-30 14:38:21 1606747101059414| TEST[web::server::api::ApiControllerTest]:1090(micro), 68(objs)

 I |2020-11-30 14:38:21 1606747101059724| TEST[web::server::handler::AuthorizationHandlerTest]:START...
 V |2020-11-30 14:38:21 1606747101060020| TEST[web::server::handler::AuthorizationHandlerTest]:header="Basic Zm9vOmJhcg==" -> user="foo" password="bar"
 V |2020-11-30 14:38:21 1606747101060313| TEST[web::server::handler::AuthorizationHandlerTest]:header="Basic Zm9vOmJhcg==" -> user="foo" password="bar"
 I |2020-11-30 14:38:21 1606747101060599| TEST[web::server::handler::AuthorizationHandlerTest]:FINISHED - success!
 I |2020-11-30 14:38:21 1606747101060935| TEST[web::server::handler::AuthorizationHandlerTest]:593(micro), 15(objs)

 I |2020-11-30 14:38:21 1606747101061246| TEST[web::PipelineTest]:START...
 D |2020-11-30 14:38:21 1606747101061829| ClientServerTestRunner:Running server on port 0. Timeout 600000000(micro)
 D |2020-11-30 14:38:21 1606747101062393| TEST[web::PipelineTest]:want to Receive 294000 bytes
 D |2020-11-30 14:38:21 1606747101062623| TEST[web::PipelineTest]:Sending 183000 bytes
 D |2020-11-30 14:38:21 1606747101105735| ClientServerTestRunner:Finished with time 43903(micro). Stopping server...
 I |2020-11-30 14:38:22 1606747102116478| TEST[web::PipelineTest]:FINISHED - success!
 I |2020-11-30 14:38:22 1606747102116876| TEST[web::PipelineTest]:1054920(micro), 30307(objs)

 I |2020-11-30 14:38:22 1606747102117166| TEST[web::PipelineTest]:START...
 E |2020-11-30 14:38:22 1606747102119205| [oatpp::network::tcp::server::ConnectionProvider::instantiateServer()]:Error. Call to getaddrinfo() failed with result=8: Operation not permitted
libc++abi.dylib: terminating with uncaught exception of type std::runtime_error: [oatpp::network::tcp::server::ConnectionProvider::instantiateServer()]: Error. Call to getaddrinfo() failed.


0% tests passed, 1 tests failed out of 1

Total Test time (real) =  24.15 sec

The following tests FAILED:
          1 - oatppAllTests (Child aborted)
Errors while running CTest
make: *** [Makefile:149: test] Erro
```
