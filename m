From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2020.3 -> 2021.8.0
Date: Sun, 05 Feb 2023 22:57:10 +0000
Message-ID: <214762.c1418288171@nixpkgs.nixlore.dev>
In-Reply-To: <214762@nixpkgs.nixlore.dev>
References: <214762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214762#issuecomment-1418288171
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails horribly on i686-linux. :see_no_evil:
```
tbb-i686-linux> [ 47%] Building CXX object test/CMakeFiles/test_join_node_msg_key_matching.dir/tbb/test_join_node_msg_key_matching.cpp.o
tbb-i686-linux> during RTL pass: expand
tbb-i686-linux> In file included from /build/source/src/tbb/../../include/tbb/flow_graph.h:17,
tbb-i686-linux>                  from /build/source/test/tbb/test_flow_graph_whitebox.cpp:35:
tbb-i686-linux> /build/source/src/tbb/../../include/tbb/../oneapi/tbb/flow_graph.h: In member function 'bool tbb::detail::d1::limiter_node<int, int>::_ZThn20_N3tbb6detail2d112limiter_nodeIiiE18register_successorERNS1_8receiverIiEE.artificial_thunk.0(tbb::detail::d1::limiter_node<int, int>::successor_type&)':
tbb-i686-linux> /build/source/src/tbb/../../include/tbb/../oneapi/tbb/flow_graph.h:2032:38: internal compiler error: in expand_expr_real_1, at expr.c:10281
tbb-i686-linux>  2032 |         spin_mutex::scoped_lock lock(my_mutex);
tbb-i686-linux>       |                                      ^~~~~~~~
tbb-i686-linux> 0x93484a9 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, char**, diagnostic_t)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x934866b internal_error(char const*, ...)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x82b3e15 fancy_abort(char const*, int, char const*)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x8280e37 expand_expr_real_1(tree_node*, rtx_def*, machine_mode, expand_modifier, rtx_def**, bool) [clone .cold]
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x863cd83 expand_operands(tree_node*, tree_node*, rtx_def*, rtx_def**, rtx_def**, expand_modifier)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x864a6da expand_expr_real_2(separate_ops*, rtx_def*, machine_mode, expand_modifier)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x8638c2e expand_expr_real_1(tree_node*, rtx_def*, machine_mode, expand_modifier, rtx_def**, bool)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x8642645 expand_expr_addr_expr_1(tree_node*, rtx_def*, scalar_int_mode, expand_modifier, unsigned char)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x86423af expand_expr_addr_expr_1(tree_node*, rtx_def*, scalar_int_mode, expand_modifier, unsigned char)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x86388c3 expand_expr_real_1(tree_node*, rtx_def*, machine_mode, expand_modifier, rtx_def**, bool)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x8644e65 store_expr(tree_node*, rtx_def*, int, bool, bool)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x8646578 expand_assignment(tree_node*, tree_node*, bool) [clone .part.0]
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x853b06a expand_gimple_stmt(gimple*)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x85417e9 (anonymous namespace)::pass_expand::execute(function*)
tbb-i686-linux> 	???:0
tbb-i686-linux> Please submit a full bug report,
tbb-i686-linux> with preprocessed source if appropriate.
tbb-i686-linux> Please include the complete backtrace with any bug report.
tbb-i686-linux> See <https://gcc.gnu.org/bugs/> for instructions.
tbb-i686-linux> make[2]: *** [test/CMakeFiles/test_flow_graph_whitebox.dir/build.make:76: test/CMakeFiles/test_flow_graph_whitebox.dir/tbb/test_flow_graph_whitebox.cpp.o] Error 1
tbb-i686-linux> make[1]: *** [CMakeFiles/Makefile2:1558: test/CMakeFiles/test_flow_graph_whitebox.dir/all] Error 2
tbb-i686-linux> make[1]: *** Waiting for unfinished jobs....
tbb-i686-linux> during RTL pass: expand
tbb-i686-linux> In file included from /build/source/src/tbb/../../include/tbb/flow_graph.h:17,
tbb-i686-linux>                  from /build/source/test/tbb/test_eh_flow_graph.cpp:25:
tbb-i686-linux> /build/source/src/tbb/../../include/tbb/../oneapi/tbb/flow_graph.h: In member function 'bool tbb::detail::d1::input_node<std::tuple<int, int> >::_ZThn16_N3tbb6detail2d110input_nodeISt5tupleIJiiEEE18register_successorERNS1_8receiverIS4_EE.artificial_thunk.0(tbb::detail::d1::input_node<std::tuple<int, int> >::successor_type&)':
tbb-i686-linux> /build/source/src/tbb/../../include/tbb/../oneapi/tbb/flow_graph.h:594:38: internal compiler error: in expand_expr_real_1, at expr.c:10281
tbb-i686-linux> 0x93484a9 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, char**, diagnostic_t)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x934866b internal_error(char const*, ...)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x82b3e15 fancy_abort(char const*, int, char const*)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x8280e37 expand_expr_real_1(tree_node*, rtx_def*, machine_mode, expand_modifier, rtx_def**, bool) [clone .cold]
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x863cd83 expand_operands(tree_node*, tree_node*, rtx_def*, rtx_def**, rtx_def**, expand_modifier)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x864a6da expand_expr_real_2(separate_ops*, rtx_def*, machine_mode, expand_modifier)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x8638c2e expand_expr_real_1(tree_node*, rtx_def*, machine_mode, expand_modifier, rtx_def**, bool)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x8642645 expand_expr_addr_expr_1(tree_node*, rtx_def*, scalar_int_mode, expand_modifier, unsigned char)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x86423af expand_expr_addr_expr_1(tree_node*, rtx_def*, scalar_int_mode, expand_modifier, unsigned char)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x86388c3 expand_expr_real_1(tree_node*, rtx_def*, machine_mode, expand_modifier, rtx_def**, bool)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x8644e65 store_expr(tree_node*, rtx_def*, int, bool, bool)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x8646578 expand_assignment(tree_node*, tree_node*, bool) [clone .part.0]
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x853b06a expand_gimple_stmt(gimple*)
tbb-i686-linux> 	???:0
tbb-i686-linux> 0x85417e9 (anonymous namespace)::pass_expand::execute(function*)
tbb-i686-linux> 	???:0
tbb-i686-linux> Please submit a full bug report,
tbb-i686-linux> with preprocessed source if appropriate.
tbb-i686-linux> Please include the complete backtrace with any bug report.
tbb-i686-linux> See <https://gcc.gnu.org/bugs/> for instructions.
tbb-i686-linux> make[2]: *** [test/CMakeFiles/test_eh_flow_graph.dir/build.make:76: test/CMakeFiles/test_eh_flow_graph.dir/tbb/test_eh_flow_graph.cpp.o] Error 1
tbb-i686-linux> make[1]: *** [CMakeFiles/Makefile2:1480: test/CMakeFiles/test_eh_flow_graph.dir/all] Error 2
tbb-i686-linux> [ 48%] Linking CXX executable ../gnu_11.3_cxx11_32_release/test_indexer_node
tbb-i686-linux> [ 48%] Built target test_indexer_node
tbb-i686-linux> [ 48%] Linking CXX executable ../gnu_11.3_cxx11_32_release/test_join_node_msg_key_matching
tbb-i686-linux> [ 48%] Built target test_join_node_msg_key_matching
tbb-i686-linux> [ 48%] Linking CXX executable ../gnu_11.3_cxx11_32_release/test_join_node_key_matching
tbb-i686-linux> [ 48%] Built target test_join_node_key_matching
tbb-i686-linux> [ 49%] Linking CXX executable ../gnu_11.3_cxx11_32_release/test_join_node
tbb-i686-linux> [ 49%] Built target test_join_node
tbb-i686-linux> make: *** [Makefile:166: all] Error 2
error: builder for '/nix/store/c9bisy0as3qa6lhzwgvr7jhjv4xdcmlf-tbb-2021.8.0.drv' failed with exit code 2;
```
