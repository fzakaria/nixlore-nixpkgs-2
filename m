From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Many updates
Date: Sat, 09 Jan 2021 02:43:56 +0000
Message-ID: <108801.c757082679@nixpkgs.nixlore.dev>
In-Reply-To: <108801@nixpkgs.nixlore.dev>
References: <108801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108801#issuecomment-757082679
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unbfortunately git is very dumb on this aspect. Even if you use git commands to highlight a change, it treats it as a delete-plus-create.

On the case at point, libjson-rpc-cpp fails with this message:

>
> libjson-rpc-cpp> build flags: SHELL=/nix/store/zcl19h06322c3kss6bvf05w2pxg4kfll-bash-4.4-p23/bin/bash
> libjson-rpc-cpp> Scanning dependencies of target jsonrpccommon
> libjson-rpc-cpp> [  1%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpccommon.dir/common/errors.cpp.o
> libjson-rpc-cpp> [  2%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpccommon.dir/common/exception.cpp.o
> libjson-rpc-cpp> [  4%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpccommon.dir/common/procedure.cpp.o
> libjson-rpc-cpp> [  5%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpccommon.dir/common/specificationparser.cpp.o
> libjson-rpc-cpp> /build/source/src/jsonrpccpp/common/specificationparser.cpp: In static member function 'static std::vector<jsonrpc::Procedure> jsonrpc::SpecificationParser::GetProceduresFromString(const string&)':
> libjson-rpc-cpp> /build/source/src/jsonrpccpp/common/specificationparser.cpp:27:16: warning: 'Reader' is deprecated: Use CharReader and CharReaderBuilder instead. [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
> libjson-rpc-cpp>    27 |   Json::Reader reader;
> libjson-rpc-cpp>       |                ^~~~~~
> libjson-rpc-cpp> In file included from /nix/store/flfgmrd00q5dh6mr4dfd7yhfmw48284f-jsoncpp-1.9.4-dev/include/json/json.h:11,
> libjson-rpc-cpp>                  from /build/source/Build/gen/jsonrpccpp/common/jsonparser.h:13,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/common/procedure.h:16,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/common/specificationparser.h:13,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/common/specificationparser.cpp:10:
> libjson-rpc-cpp> /nix/store/flfgmrd00q5dh6mr4dfd7yhfmw48284f-jsoncpp-1.9.4-dev/include/json/reader.h:37:63: note: declared here
> libjson-rpc-cpp>    37 |     "Use CharReader and CharReaderBuilder instead.") JSON_API Reader {
> libjson-rpc-cpp>       |                                                               ^~~~~~
> libjson-rpc-cpp> /build/source/src/jsonrpccpp/common/specificationparser.cpp:27:16: warning: 'Json::Reader::Reader()' is deprecated: Use CharReader and CharReaderBuilder instead [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
> libjson-rpc-cpp>    27 |   Json::Reader reader;
> libjson-rpc-cpp>       |                ^~~~~~
> libjson-rpc-cpp> In file included from /nix/store/flfgmrd00q5dh6mr4dfd7yhfmw48284f-jsoncpp-1.9.4-dev/include/json/json.h:11,
> libjson-rpc-cpp>                  from /build/source/Build/gen/jsonrpccpp/common/jsonparser.h:13,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/common/procedure.h:16,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/common/specificationparser.h:13,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/common/specificationparser.cpp:10:
> libjson-rpc-cpp> /nix/store/flfgmrd00q5dh6mr4dfd7yhfmw48284f-jsoncpp-1.9.4-dev/include/json/reader.h:56:3: note: declared here
> libjson-rpc-cpp>    56 |   Reader();
> libjson-rpc-cpp>       |   ^~~~~~
> libjson-rpc-cpp> [  6%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpccommon.dir/common/specificationwriter.cpp.o
> libjson-rpc-cpp> [  8%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpccommon.dir/common/streamreader.cpp.o
> libjson-rpc-cpp> [  9%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpccommon.dir/common/streamwriter.cpp.o
> libjson-rpc-cpp> [ 10%] Linking CXX shared library ../../lib/libjsonrpccpp-common.so
> libjson-rpc-cpp> [ 10%] Built target jsonrpccommon
> libjson-rpc-cpp> Scanning dependencies of target jsonrpcserver
> libjson-rpc-cpp> [ 12%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/server/abstractprotocolhandler.cpp.o
> libjson-rpc-cpp> /build/source/src/jsonrpccpp/server/abstractprotocolhandler.cpp: In member function 'virtual void jsonrpc::AbstractProtocolHandler::HandleRequest(const string&, std::string&)':
> libjson-rpc-cpp> /build/source/src/jsonrpccpp/server/abstractprotocolhandler.cpp:31:16: warning: 'Reader' is deprecated: Use CharReader and CharReaderBuilder instead. [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
> libjson-rpc-cpp>    31 |   Json::Reader reader;
> libjson-rpc-cpp>       |                ^~~~~~
> libjson-rpc-cpp> In file included from /nix/store/flfgmrd00q5dh6mr4dfd7yhfmw48284f-jsoncpp-1.9.4-dev/include/json/json.h:11,
> libjson-rpc-cpp>                  from /build/source/Build/gen/jsonrpccpp/common/jsonparser.h:13,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/../jsonrpccpp/common/procedure.h:16,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/server/abstractprotocolhandler.h:17,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/server/abstractprotocolhandler.cpp:10:
> libjson-rpc-cpp> /nix/store/flfgmrd00q5dh6mr4dfd7yhfmw48284f-jsoncpp-1.9.4-dev/include/json/reader.h:37:63: note: declared here
> libjson-rpc-cpp>    37 |     "Use CharReader and CharReaderBuilder instead.") JSON_API Reader {
> libjson-rpc-cpp>       |                                                               ^~~~~~
> libjson-rpc-cpp> /build/source/src/jsonrpccpp/server/abstractprotocolhandler.cpp:31:16: warning: 'Json::Reader::Reader()' is deprecated: Use CharReader and CharReaderBuilder instead [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
> libjson-rpc-cpp>    31 |   Json::Reader reader;
> libjson-rpc-cpp>       |                ^~~~~~
> libjson-rpc-cpp> In file included from /nix/store/flfgmrd00q5dh6mr4dfd7yhfmw48284f-jsoncpp-1.9.4-dev/include/json/json.h:11,
> libjson-rpc-cpp>                  from /build/source/Build/gen/jsonrpccpp/common/jsonparser.h:13,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/../jsonrpccpp/common/procedure.h:16,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/server/abstractprotocolhandler.h:17,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/server/abstractprotocolhandler.cpp:10:
> libjson-rpc-cpp> /nix/store/flfgmrd00q5dh6mr4dfd7yhfmw48284f-jsoncpp-1.9.4-dev/include/json/reader.h:56:3: note: declared here
> libjson-rpc-cpp>    56 |   Reader();
> libjson-rpc-cpp>       |   ^~~~~~
> libjson-rpc-cpp> [ 13%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/server/abstractserverconnector.cpp.o
> libjson-rpc-cpp> [ 15%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/server/abstractthreadedserver.cpp.o
> libjson-rpc-cpp> [ 16%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/server/requesthandlerfactory.cpp.o
> libjson-rpc-cpp> [ 17%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/server/rpcprotocolserver12.cpp.o
> libjson-rpc-cpp> /build/source/src/jsonrpccpp/server/rpcprotocolserver12.cpp: In member function 'virtual void jsonrpc::RpcProtocolServer12::HandleRequest(const string&, std::string&)':
> libjson-rpc-cpp> /build/source/src/jsonrpccpp/server/rpcprotocolserver12.cpp:25:16: warning: 'Reader' is deprecated: Use CharReader and CharReaderBuilder instead. [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
> libjson-rpc-cpp>    25 |   Json::Reader reader;
> libjson-rpc-cpp>       |                ^~~~~~
> libjson-rpc-cpp> In file included from /nix/store/flfgmrd00q5dh6mr4dfd7yhfmw48284f-jsoncpp-1.9.4-dev/include/json/json.h:11,
> libjson-rpc-cpp>                  from /build/source/Build/gen/jsonrpccpp/common/jsonparser.h:13,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/../jsonrpccpp/common/procedure.h:16,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/server/abstractprotocolhandler.h:17,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/server/rpcprotocolserver12.h:13,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/server/rpcprotocolserver12.cpp:10:
> libjson-rpc-cpp> /nix/store/flfgmrd00q5dh6mr4dfd7yhfmw48284f-jsoncpp-1.9.4-dev/include/json/reader.h:37:63: note: declared here
> libjson-rpc-cpp>    37 |     "Use CharReader and CharReaderBuilder instead.") JSON_API Reader {
> libjson-rpc-cpp>       |                                                               ^~~~~~
> libjson-rpc-cpp> /build/source/src/jsonrpccpp/server/rpcprotocolserver12.cpp:25:16: warning: 'Json::Reader::Reader()' is deprecated: Use CharReader and CharReaderBuilder instead [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
> libjson-rpc-cpp>    25 |   Json::Reader reader;
> libjson-rpc-cpp>       |                ^~~~~~
> libjson-rpc-cpp> In file included from /nix/store/flfgmrd00q5dh6mr4dfd7yhfmw48284f-jsoncpp-1.9.4-dev/include/json/json.h:11,
> libjson-rpc-cpp>                  from /build/source/Build/gen/jsonrpccpp/common/jsonparser.h:13,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/../jsonrpccpp/common/procedure.h:16,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/server/abstractprotocolhandler.h:17,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/server/rpcprotocolserver12.h:13,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/server/rpcprotocolserver12.cpp:10:
> libjson-rpc-cpp> /nix/store/flfgmrd00q5dh6mr4dfd7yhfmw48284f-jsoncpp-1.9.4-dev/include/json/reader.h:56:3: note: declared here
> libjson-rpc-cpp>    56 |   Reader();
> libjson-rpc-cpp>       |   ^~~~~~
> libjson-rpc-cpp> [ 19%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/server/rpcprotocolserverv1.cpp.o
> libjson-rpc-cpp> [ 20%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/server/rpcprotocolserverv2.cpp.o
> libjson-rpc-cpp> [ 21%] Building CXX object src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/server/connectors/httpserver.cpp.o
> libjson-rpc-cpp> /build/source/src/jsonrpccpp/server/connectors/httpserver.cpp: In member function 'virtual bool jsonrpc::HttpServer::StartListening()':
> libjson-rpc-cpp> /build/source/src/jsonrpccpp/server/connectors/httpserver.cpp:79:60: error: invalid conversion from 'int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, size_t*, void**)' {aka 'int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, long unsigned int*, void**)'} to 'MHD_AccessHandlerCallback' {aka 'MHD_Result (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, long unsigned int*, void**)'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
> libjson-rpc-cpp>    79 |             mhd_flags, this->port, NULL, NULL, HttpServer::callback, this,
> libjson-rpc-cpp>       |                                                ~~~~~~~~~~~~^~~~~~~~
> libjson-rpc-cpp>       |                                                            |
> glibjson-rpc-cpp>       |                                                            int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, size_t*, void**) {aka int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, long unsigned int*, void**)}
> libjson-rpc-cpp> In file included from /build/source/src/jsonrpccpp/server/connectors/httpserver.h:33,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/server/connectors/httpserver.cpp:10:
> libjson-rpc-cpp> /nix/store/qfyczzgvf9ykamaaj78i8m6ca0vvxr42-libmicrohttpd-0.9.72-dev/include/microhttpd.h:2443:45: note:   initializing argument 5 of 'MHD_Daemon* MHD_start_daemon(unsigned int, uint16_t, MHD_AcceptPolicyCallback, void*, MHD_AccessHandlerCallback, void*, ...)'
> libjson-rpc-cpp>  2443 |                   MHD_AccessHandlerCallback dh, void *dh_cls,
> libjson-rpc-cpp>       |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~^~
> libjson-rpc-cpp> /build/source/src/jsonrpccpp/server/connectors/httpserver.cpp:89:25: error: invalid conversion from 'int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, size_t*, void**)' {aka 'int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, long unsigned int*, void**)'} to 'MHD_AccessHandlerCallback' {aka 'MHD_Result (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, long unsigned int*, void**)'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
> libjson-rpc-cpp>    89 |             HttpServer::callback, this, MHD_OPTION_HTTPS_MEM_KEY,
> libjson-rpc-cpp>       |             ~~~~~~~~~~~~^~~~~~~~
> libjson-rpc-cpp>       |                         |
> libjson-rpc-cpp>       |                         int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, size_t*, void**) {aka int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, long unsigned int*, void**)}
> libjson-rpc-cpp> In file included from /build/source/src/jsonrpccpp/server/connectors/httpserver.h:33,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/server/connectors/httpserver.cpp:10:
> libjson-rpc-cpp> /nix/store/qfyczzgvf9ykamaaj78i8m6ca0vvxr42-libmicrohttpd-0.9.72-dev/include/microhttpd.h:2443:45: note:   initializing argument 5 of 'MHD_Daemon* MHD_start_daemon(unsigned int, uint16_t, MHD_AcceptPolicyCallback, void*, MHD_AccessHandlerCallback, void*, ...)'
> libjson-rpc-cpp>  2443 |                   MHD_AccessHandlerCallback dh, void *dh_cls,
> libjson-rpc-cpp>       |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~^~
> libjson-rpc-cpp> /build/source/src/jsonrpccpp/server/connectors/httpserver.cpp:98:58: error: invalid conversion from 'int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, size_t*, void**)' {aka 'int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, long unsigned int*, void**)'} to 'MHD_AccessHandlerCallback' {aka 'MHD_Result (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, long unsigned int*, void**)'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
> libjson-rpc-cpp>    98 |           mhd_flags, this->port, NULL, NULL, HttpServer::callback, this,
> libjson-rpc-cpp>       |                                              ~~~~~~~~~~~~^~~~~~~~
> libjson-rpc-cpp>       |                                                          |
> libjson-rpc-cpp>       |                                                          int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, size_t*, void**) {aka int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, long unsigned int*, void**)}
> libjson-rpc-cpp> In file included from /build/source/src/jsonrpccpp/server/connectors/httpserver.h:33,
> libjson-rpc-cpp>                  from /build/source/src/jsonrpccpp/server/connectors/httpserver.cpp:10:
> libjson-rpc-cpp> /nix/store/qfyczzgvf9ykamaaj78i8m6ca0vvxr42-libmicrohttpd-0.9.72-dev/include/microhttpd.h:2443:45: note:   initializing argument 5 of 'MHD_Daemon* MHD_start_daemon(unsigned int, uint16_t, MHD_AcceptPolicyCallback, void*, MHD_AccessHandlerCallback, void*, ...)'
> libjson-rpc-cpp>  2443 |                   MHD_AccessHandlerCallback dh, void *dh_cls,
> libjson-rpc-cpp>       |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~^~
> libjson-rpc-cpp> make[2]: *** [src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/build.make:173: src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/server/connectors/httpserver.cpp.o] Error 1
> libjson-rpc-cpp> make[1]: *** [CMakeFiles/Makefile2:253: src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/all] Error 2
> libjson-rpc-cpp> make: *** [Makefile:182: all] Error 2
> error: --- Error ----------------------------------------------------------------------------------------------------------------- nix
> error: --- Error --- nix-daemon
> builder for '/nix/store/fljvpghjijn9x3lmyxix1r3d4l8w4qqh-libjson-rpc-cpp-1.3.0.drv' failed with exit code 2; last 10 log lines:
>         |                                                          |
>         |                                                          int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, size_t*, void**) {aka int (*)(void*, MHD_Connection*, const char*, const char*, const char*, const char*, long unsigned int*, void**)}
>   In file included from /build/source/src/jsonrpccpp/server/connectors/httpserver.h:33,
>                    from /build/source/src/jsonrpccpp/server/connectors/httpserver.cpp:10:
>   /nix/store/qfyczzgvf9ykamaaj78i8m6ca0vvxr42-libmicrohttpd-0.9.72-dev/include/microhttpd.h:2443:45: note:   initializing argument 5 of 'MHD_Daemon* MHD_start_daemon(unsigned int, uint16_t, MHD_AcceptPolicyCallback, void*, MHD_AccessHandlerCallback, void*, ...)'
>    2443 |                   MHD_AccessHandlerCallback dh, void *dh_cls,
>         |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~^~
>   make[2]: *** [src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/build.make:173: src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/server/connectors/httpserver.cpp.o] Error 1
>   make[1]: *** [CMakeFiles/Makefile2:253: src/jsonrpccpp/CMakeFiles/jsonrpcserver.dir/all] Error 2
>   make: *** [Makefile:182: all] Error 2
