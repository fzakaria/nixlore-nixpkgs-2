From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Tue, 14 Oct 2025 23:50:43 +0000
Message-ID: <230623.c3404004673@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-3404004673
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a dockerized server installed, but it looks like I unfortunately need to have both the server and agent before a PR can be made - the options depend on each other too much.
~~In any case, I got the manager _almost_ compiling - it gets through the initial dependency setup, but ends up with a build error. My current guess is the cmake version - I'm developing against `nixos-unstable`, which has cmake version **4.1**. `25.05` has cmake **3.30**, and the documentation [seems to suggest](https://documentation.wazuh.com/current/deployment-options/wazuh-from-sources/wazuh-server/index.html) **3.12**.~~

~~I'm not confident that is the issue, but it seemed a good place to start.  `cmake_x_x`  packages don't seem to be available (like you have with `linux_6_17`), so I'm not sure what the best option is at this point. Does cmake just generally always work, or is Wazuh the odd one out depending on an old version? I'm not all that familiar with C compilers in general, so input would be appreciated.~~

I talked to Wazuh about this directly; they don't use as many hardening flags in compilation which causes this error to be fatal. Applying a patch to `rocksdb` to backport a change made upstream that hasn't made it to wazuh fixed the issue.

  Logs for posterity
```lua
make[1]: Leaving directory '/build/src/external/jemalloc'
cd external/rocksdb/ && mkdir -p build && cd build && cmake .. -DCMAKE_BUILD_TYPE=Release -DWITH_GFLAGS=0 -DWITH_TESTS=0 -DWITH_BENCHMARK_TOOLS=0 -DWITH_TOOLS=0 -DUSE_RTTI=1 -DROCKSDB_BUILD_SHARED=1 -DWITH_BZ2=1 -D>
-- The CXX compiler identification is GNU 14.3.0
-- The C compiler identification is GNU 14.3.0
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Found BZip2: /build/src/external/bzip2/libbz2.a (found version "1.0.8")
-- Looking for BZ2_bzCompressInit
-- Looking for BZ2_bzCompressInit - found
-- Performing Test HAVE_OMIT_LEAF_FRAME_POINTER
-- Performing Test HAVE_OMIT_LEAF_FRAME_POINTER - Success
-- Performing Test BUILTIN_ATOMIC
-- Performing Test BUILTIN_ATOMIC - Success
-- Could NOT find uring (missing: uring_LIBRARIES uring_INCLUDE_DIR)
-- Enabling RTTI in all builds
-- Performing Test HAVE_FALLOCATE
-- Performing Test HAVE_FALLOCATE - Success
-- Performing Test HAVE_SYNC_FILE_RANGE_WRITE
-- Performing Test HAVE_SYNC_FILE_RANGE_WRITE - Success
-- Performing Test HAVE_PTHREAD_MUTEX_ADAPTIVE_NP
-- Performing Test HAVE_PTHREAD_MUTEX_ADAPTIVE_NP - Success
-- Looking for malloc_usable_size
-- Looking for malloc_usable_size - found
-- Looking for sched_getcpu
-- Looking for sched_getcpu - found
-- Looking for getauxval
-- Looking for getauxval - not found
-- Looking for F_FULLFSYNC
-- Looking for F_FULLFSYNC - not found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- ROCKSDB_PLUGINS:
-- ROCKSDB PLUGINS TO BUILD
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- JNI library is disabled
-- Configuring done (2.2s)
-- Generating done (0.1s)
-- Build files have been written to: /build/src/external/rocksdb/build
make[1]: Entering directory '/build/src/external/rocksdb/build'
[  0%] Building CXX object CMakeFiles/rocksdb.dir/cache/cache.cc.o
[  0%] Building CXX object CMakeFiles/rocksdb.dir/cache/cache_entry_roles.cc.o
[  0%] Building CXX object CMakeFiles/rocksdb.dir/cache/cache_key.cc.o
[  0%] Building CXX object CMakeFiles/rocksdb.dir/cache/cache_helpers.cc.o
[  1%] Building CXX object CMakeFiles/rocksdb.dir/cache/cache_reservation_manager.cc.o
[  1%] Building CXX object CMakeFiles/rocksdb.dir/cache/charged_cache.cc.o
[  1%] Building CXX object CMakeFiles/rocksdb.dir/cache/clock_cache.cc.o
[  1%] Building CXX object CMakeFiles/rocksdb.dir/cache/compressed_secondary_cache.cc.o
[  1%] Building CXX object CMakeFiles/rocksdb.dir/cache/lru_cache.cc.o
[  1%] Building CXX object CMakeFiles/rocksdb.dir/cache/secondary_cache.cc.o
[  1%] Building CXX object CMakeFiles/rocksdb.dir/cache/secondary_cache_adapter.cc.o
[  2%] Building CXX object CMakeFiles/rocksdb.dir/cache/sharded_cache.cc.o
[  2%] Building CXX object CMakeFiles/rocksdb.dir/db/arena_wrapped_db_iter.cc.o
[  2%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/blob_contents.cc.o
[  2%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/blob_fetcher.cc.o
[  2%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/blob_file_addition.cc.o
[  2%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/blob_file_builder.cc.o
[  3%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/blob_file_cache.cc.o
[  3%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/blob_file_garbage.cc.o
[  3%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/blob_file_meta.cc.o
[  3%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/blob_file_reader.cc.o
[  3%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/blob_garbage_meter.cc.o
[  3%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/blob_log_format.cc.o
[  3%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/blob_log_sequential_reader.cc.o
[  4%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/blob_log_writer.cc.o
[  4%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/blob_source.cc.o
[  4%] Building CXX object CMakeFiles/rocksdb.dir/db/blob/prefetch_buffer_collection.cc.o
[  4%] Building CXX object CMakeFiles/rocksdb.dir/db/builder.cc.o
[  4%] Building CXX object CMakeFiles/rocksdb.dir/db/c.cc.o
[  4%] Building CXX object CMakeFiles/rocksdb.dir/db/column_family.cc.o
[  4%] Building CXX object CMakeFiles/rocksdb.dir/db/compaction/compaction.cc.o
[  5%] Building CXX object CMakeFiles/rocksdb.dir/db/compaction/compaction_iterator.cc.o
[  5%] Building CXX object CMakeFiles/rocksdb.dir/db/compaction/compaction_picker.cc.o
[  5%] Building CXX object CMakeFiles/rocksdb.dir/db/compaction/compaction_job.cc.o
[  5%] Building CXX object CMakeFiles/rocksdb.dir/db/compaction/compaction_picker_fifo.cc.o
[  5%] Building CXX object CMakeFiles/rocksdb.dir/db/compaction/compaction_picker_level.cc.o
[  5%] Building CXX object CMakeFiles/rocksdb.dir/db/compaction/compaction_picker_universal.cc.o
[  6%] Building CXX object CMakeFiles/rocksdb.dir/db/compaction/compaction_service_job.cc.o
[  6%] Building CXX object CMakeFiles/rocksdb.dir/db/compaction/compaction_state.cc.o
[  6%] Building CXX object CMakeFiles/rocksdb.dir/db/compaction/compaction_outputs.cc.o
[  6%] Building CXX object CMakeFiles/rocksdb.dir/db/compaction/sst_partitioner.cc.o
[  6%] Building CXX object CMakeFiles/rocksdb.dir/db/compaction/subcompaction_state.cc.o
[  6%] Building CXX object CMakeFiles/rocksdb.dir/db/convenience.cc.o
[  6%] Building CXX object CMakeFiles/rocksdb.dir/db/db_filesnapshot.cc.o
[  7%] Building CXX object CMakeFiles/rocksdb.dir/db/db_impl/compacted_db_impl.cc.o
[  7%] Building CXX object CMakeFiles/rocksdb.dir/db/db_impl/db_impl.cc.o
[  7%] Building CXX object CMakeFiles/rocksdb.dir/db/db_impl/db_impl_write.cc.o
[  7%] Building CXX object CMakeFiles/rocksdb.dir/db/db_impl/db_impl_compaction_flush.cc.o
[  7%] Building CXX object CMakeFiles/rocksdb.dir/db/db_impl/db_impl_files.cc.o
[  7%] Building CXX object CMakeFiles/rocksdb.dir/db/db_impl/db_impl_open.cc.o
[  7%] Building CXX object CMakeFiles/rocksdb.dir/db/db_impl/db_impl_debug.cc.o
[  8%] Building CXX object CMakeFiles/rocksdb.dir/db/db_impl/db_impl_experimental.cc.o
[  8%] Building CXX object CMakeFiles/rocksdb.dir/db/db_impl/db_impl_readonly.cc.o
[  8%] Building CXX object CMakeFiles/rocksdb.dir/db/db_impl/db_impl_secondary.cc.o
[  8%] Building CXX object CMakeFiles/rocksdb.dir/db/db_info_dumper.cc.o
[  8%] Building CXX object CMakeFiles/rocksdb.dir/db/db_iter.cc.o
[  8%] Building CXX object CMakeFiles/rocksdb.dir/db/dbformat.cc.o
[  9%] Building CXX object CMakeFiles/rocksdb.dir/db/error_handler.cc.o
[  9%] Building CXX object CMakeFiles/rocksdb.dir/db/event_helpers.cc.o
[  9%] Building CXX object CMakeFiles/rocksdb.dir/db/experimental.cc.o
[  9%] Building CXX object CMakeFiles/rocksdb.dir/db/external_sst_file_ingestion_job.cc.o
[  9%] Building CXX object CMakeFiles/rocksdb.dir/db/file_indexer.cc.o
[  9%] Building CXX object CMakeFiles/rocksdb.dir/db/flush_job.cc.o
[  9%] Building CXX object CMakeFiles/rocksdb.dir/db/flush_scheduler.cc.o
[ 10%] Building CXX object CMakeFiles/rocksdb.dir/db/forward_iterator.cc.o
[ 10%] Building CXX object CMakeFiles/rocksdb.dir/db/import_column_family_job.cc.o
[ 10%] Building CXX object CMakeFiles/rocksdb.dir/db/internal_stats.cc.o
[ 10%] Building CXX object CMakeFiles/rocksdb.dir/db/logs_with_prep_tracker.cc.o
[ 10%] Building CXX object CMakeFiles/rocksdb.dir/db/log_reader.cc.o
[ 10%] Building CXX object CMakeFiles/rocksdb.dir/db/log_writer.cc.o
[ 10%] Building CXX object CMakeFiles/rocksdb.dir/db/malloc_stats.cc.o
[ 11%] Building CXX object CMakeFiles/rocksdb.dir/db/memtable.cc.o
[ 11%] Building CXX object CMakeFiles/rocksdb.dir/db/memtable_list.cc.o
[ 11%] Building CXX object CMakeFiles/rocksdb.dir/db/merge_helper.cc.o
[ 11%] Building CXX object CMakeFiles/rocksdb.dir/db/merge_operator.cc.o
[ 11%] Building CXX object CMakeFiles/rocksdb.dir/db/output_validator.cc.o
[ 11%] Building CXX object CMakeFiles/rocksdb.dir/db/periodic_task_scheduler.cc.o
[ 12%] Building CXX object CMakeFiles/rocksdb.dir/db/range_del_aggregator.cc.o
[ 12%] Building CXX object CMakeFiles/rocksdb.dir/db/range_tombstone_fragmenter.cc.o
[ 12%] Building CXX object CMakeFiles/rocksdb.dir/db/repair.cc.o
[ 12%] Building CXX object CMakeFiles/rocksdb.dir/db/seqno_to_time_mapping.cc.o
[ 12%] Building CXX object CMakeFiles/rocksdb.dir/db/snapshot_impl.cc.o
[ 12%] Building CXX object CMakeFiles/rocksdb.dir/db/table_cache.cc.o
[ 12%] Building CXX object CMakeFiles/rocksdb.dir/db/table_properties_collector.cc.o
[ 13%] Building CXX object CMakeFiles/rocksdb.dir/db/transaction_log_impl.cc.o
[ 13%] Building CXX object CMakeFiles/rocksdb.dir/db/trim_history_scheduler.cc.o
[ 13%] Building CXX object CMakeFiles/rocksdb.dir/db/version_builder.cc.o
[ 13%] Building CXX object CMakeFiles/rocksdb.dir/db/version_edit.cc.o
[ 13%] Building CXX object CMakeFiles/rocksdb.dir/db/version_edit_handler.cc.o
[ 13%] Building CXX object CMakeFiles/rocksdb.dir/db/version_set.cc.o
[ 13%] Building CXX object CMakeFiles/rocksdb.dir/db/wal_edit.cc.o
[ 14%] Building CXX object CMakeFiles/rocksdb.dir/db/wal_manager.cc.o
[ 14%] Building CXX object CMakeFiles/rocksdb.dir/db/wide/wide_column_serialization.cc.o
[ 14%] Building CXX object CMakeFiles/rocksdb.dir/db/wide/wide_columns.cc.o
[ 14%] Building CXX object CMakeFiles/rocksdb.dir/db/write_batch.cc.o
[ 14%] Building CXX object CMakeFiles/rocksdb.dir/db/write_batch_base.cc.o
[ 14%] Building CXX object CMakeFiles/rocksdb.dir/db/write_controller.cc.o
[ 15%] Building CXX object CMakeFiles/rocksdb.dir/db/write_stall_stats.cc.o
[ 15%] Building CXX object CMakeFiles/rocksdb.dir/db/write_thread.cc.o
[ 15%] Building CXX object CMakeFiles/rocksdb.dir/env/composite_env.cc.o
[ 15%] Building CXX object CMakeFiles/rocksdb.dir/env/env.cc.o
[ 15%] Building CXX object CMakeFiles/rocksdb.dir/env/env_chroot.cc.o
[ 15%] Building CXX object CMakeFiles/rocksdb.dir/env/env_encryption.cc.o
[ 15%] Building CXX object CMakeFiles/rocksdb.dir/env/file_system.cc.o
[ 16%] Building CXX object CMakeFiles/rocksdb.dir/env/file_system_tracer.cc.o
[ 16%] Building CXX object CMakeFiles/rocksdb.dir/env/fs_remap.cc.o
[ 16%] Building CXX object CMakeFiles/rocksdb.dir/env/mock_env.cc.o
[ 16%] Building CXX object CMakeFiles/rocksdb.dir/env/unique_id_gen.cc.o
[ 16%] Building CXX object CMakeFiles/rocksdb.dir/file/delete_scheduler.cc.o
[ 16%] Building CXX object CMakeFiles/rocksdb.dir/file/file_prefetch_buffer.cc.o
[ 16%] Building CXX object CMakeFiles/rocksdb.dir/file/file_util.cc.o
[ 17%] Building CXX object CMakeFiles/rocksdb.dir/file/filename.cc.o
[ 17%] Building CXX object CMakeFiles/rocksdb.dir/file/line_file_reader.cc.o
[ 17%] Building CXX object CMakeFiles/rocksdb.dir/file/random_access_file_reader.cc.o
[ 17%] Building CXX object CMakeFiles/rocksdb.dir/file/read_write_util.cc.o
[ 17%] Building CXX object CMakeFiles/rocksdb.dir/file/readahead_raf.cc.o
[ 17%] Building CXX object CMakeFiles/rocksdb.dir/file/sequence_file_reader.cc.o
[ 18%] Building CXX object CMakeFiles/rocksdb.dir/file/sst_file_manager_impl.cc.o
[ 18%] Building CXX object CMakeFiles/rocksdb.dir/file/writable_file_writer.cc.o
[ 18%] Building CXX object CMakeFiles/rocksdb.dir/logging/auto_roll_logger.cc.o
[ 18%] Building CXX object CMakeFiles/rocksdb.dir/logging/event_logger.cc.o
[ 18%] Building CXX object CMakeFiles/rocksdb.dir/logging/log_buffer.cc.o
[ 18%] Building CXX object CMakeFiles/rocksdb.dir/memory/arena.cc.o
[ 18%] Building CXX object CMakeFiles/rocksdb.dir/memory/concurrent_arena.cc.o
[ 19%] Building CXX object CMakeFiles/rocksdb.dir/memory/jemalloc_nodump_allocator.cc.o
[ 19%] Building CXX object CMakeFiles/rocksdb.dir/memory/memkind_kmem_allocator.cc.o
[ 19%] Building CXX object CMakeFiles/rocksdb.dir/memory/memory_allocator.cc.o
[ 19%] Building CXX object CMakeFiles/rocksdb.dir/memtable/alloc_tracker.cc.o
[ 19%] Building CXX object CMakeFiles/rocksdb.dir/memtable/hash_linklist_rep.cc.o
[ 19%] Building CXX object CMakeFiles/rocksdb.dir/memtable/hash_skiplist_rep.cc.o
[ 19%] Building CXX object CMakeFiles/rocksdb.dir/memtable/skiplistrep.cc.o
[ 20%] Building CXX object CMakeFiles/rocksdb.dir/memtable/vectorrep.cc.o
[ 20%] Building CXX object CMakeFiles/rocksdb.dir/memtable/write_buffer_manager.cc.o
[ 20%] Building CXX object CMakeFiles/rocksdb.dir/monitoring/histogram.cc.o
[ 20%] Building CXX object CMakeFiles/rocksdb.dir/monitoring/histogram_windowing.cc.o
[ 20%] Building CXX object CMakeFiles/rocksdb.dir/monitoring/in_memory_stats_history.cc.o
[ 20%] Building CXX object CMakeFiles/rocksdb.dir/monitoring/instrumented_mutex.cc.o
[ 21%] Building CXX object CMakeFiles/rocksdb.dir/monitoring/iostats_context.cc.o
[ 21%] Building CXX object CMakeFiles/rocksdb.dir/monitoring/perf_context.cc.o
[ 21%] Building CXX object CMakeFiles/rocksdb.dir/monitoring/perf_level.cc.o
[ 21%] Building CXX object CMakeFiles/rocksdb.dir/monitoring/persistent_stats_history.cc.o
[ 21%] Building CXX object CMakeFiles/rocksdb.dir/monitoring/statistics.cc.o
[ 21%] Building CXX object CMakeFiles/rocksdb.dir/monitoring/thread_status_impl.cc.o
[ 21%] Building CXX object CMakeFiles/rocksdb.dir/monitoring/thread_status_updater.cc.o
[ 22%] Building CXX object CMakeFiles/rocksdb.dir/monitoring/thread_status_util.cc.o
[ 22%] Building CXX object CMakeFiles/rocksdb.dir/monitoring/thread_status_util_debug.cc.o
[ 22%] Building CXX object CMakeFiles/rocksdb.dir/options/cf_options.cc.o
[ 22%] Building CXX object CMakeFiles/rocksdb.dir/options/configurable.cc.o
[ 22%] Building CXX object CMakeFiles/rocksdb.dir/options/customizable.cc.o
[ 22%] Building CXX object CMakeFiles/rocksdb.dir/options/db_options.cc.o
[ 22%] Building CXX object CMakeFiles/rocksdb.dir/options/options.cc.o
[ 23%] Building CXX object CMakeFiles/rocksdb.dir/options/options_helper.cc.o
[ 23%] Building CXX object CMakeFiles/rocksdb.dir/options/options_parser.cc.o
[ 23%] Building CXX object CMakeFiles/rocksdb.dir/port/mmap.cc.o
[ 23%] Building CXX object CMakeFiles/rocksdb.dir/port/stack_trace.cc.o
[ 23%] Building CXX object CMakeFiles/rocksdb.dir/table/adaptive/adaptive_table_factory.cc.o
[ 23%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/binary_search_index_reader.cc.o
[ 24%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/block.cc.o
[ 24%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/block_based_table_builder.cc.o
[ 24%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/block_based_table_factory.cc.o
[ 24%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/block_based_table_iterator.cc.o
[ 24%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/block_based_table_reader.cc.o
[ 24%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/block_builder.cc.o
[ 24%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/block_cache.cc.o
[ 25%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/block_prefetcher.cc.o
[ 25%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/block_prefix_index.cc.o
[ 25%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/data_block_hash_index.cc.o
[ 25%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/data_block_footer.cc.o
[ 25%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/filter_block_reader_common.cc.o
[ 25%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/filter_policy.cc.o
[ 25%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/flush_block_policy.cc.o
[ 26%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/full_filter_block.cc.o
[ 26%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/hash_index_reader.cc.o
[ 26%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/index_builder.cc.o
[ 26%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/index_reader_common.cc.o
[ 26%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/parsed_full_filter_block.cc.o
[ 26%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/partitioned_filter_block.cc.o
[ 27%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/partitioned_index_iterator.cc.o
[ 27%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/partitioned_index_reader.cc.o
[ 27%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/reader_common.cc.o
[ 27%] Building CXX object CMakeFiles/rocksdb.dir/table/block_based/uncompression_dict_reader.cc.o
[ 27%] Building CXX object CMakeFiles/rocksdb.dir/table/block_fetcher.cc.o
[ 27%] Building CXX object CMakeFiles/rocksdb.dir/table/cuckoo/cuckoo_table_builder.cc.o
[ 27%] Building CXX object CMakeFiles/rocksdb.dir/table/cuckoo/cuckoo_table_factory.cc.o
[ 28%] Building CXX object CMakeFiles/rocksdb.dir/table/cuckoo/cuckoo_table_reader.cc.o
[ 28%] Building CXX object CMakeFiles/rocksdb.dir/table/format.cc.o
[ 28%] Building CXX object CMakeFiles/rocksdb.dir/table/get_context.cc.o
[ 28%] Building CXX object CMakeFiles/rocksdb.dir/table/iterator.cc.o
[ 28%] Building CXX object CMakeFiles/rocksdb.dir/table/merging_iterator.cc.o
[ 28%] Building CXX object CMakeFiles/rocksdb.dir/table/compaction_merging_iterator.cc.o
[ 28%] Building CXX object CMakeFiles/rocksdb.dir/table/meta_blocks.cc.o
[ 29%] Building CXX object CMakeFiles/rocksdb.dir/table/persistent_cache_helper.cc.o
[ 29%] Building CXX object CMakeFiles/rocksdb.dir/table/plain/plain_table_bloom.cc.o
[ 29%] Building CXX object CMakeFiles/rocksdb.dir/table/plain/plain_table_builder.cc.o
[ 29%] Building CXX object CMakeFiles/rocksdb.dir/table/plain/plain_table_factory.cc.o
[ 29%] Building CXX object CMakeFiles/rocksdb.dir/table/plain/plain_table_index.cc.o
[ 29%] Building CXX object CMakeFiles/rocksdb.dir/table/plain/plain_table_key_coding.cc.o
[ 30%] Building CXX object CMakeFiles/rocksdb.dir/table/plain/plain_table_reader.cc.o
[ 30%] Building CXX object CMakeFiles/rocksdb.dir/table/sst_file_dumper.cc.o
[ 30%] Building CXX object CMakeFiles/rocksdb.dir/table/sst_file_reader.cc.o
[ 30%] Building CXX object CMakeFiles/rocksdb.dir/table/sst_file_writer.cc.o
[ 30%] Building CXX object CMakeFiles/rocksdb.dir/table/table_factory.cc.o
[ 30%] Building CXX object CMakeFiles/rocksdb.dir/table/table_properties.cc.o
[ 30%] Building CXX object CMakeFiles/rocksdb.dir/table/two_level_iterator.cc.o
[ 31%] Building CXX object CMakeFiles/rocksdb.dir/table/unique_id.cc.o
[ 31%] Building CXX object CMakeFiles/rocksdb.dir/test_util/sync_point.cc.o
[ 31%] Building CXX object CMakeFiles/rocksdb.dir/test_util/sync_point_impl.cc.o
[ 31%] Building CXX object CMakeFiles/rocksdb.dir/test_util/testutil.cc.o
[ 31%] Building CXX object CMakeFiles/rocksdb.dir/test_util/transaction_test_util.cc.o
[ 31%] Building CXX object CMakeFiles/rocksdb.dir/tools/block_cache_analyzer/block_cache_trace_analyzer.cc.o
[ 31%] Building CXX object CMakeFiles/rocksdb.dir/tools/dump/db_dump_tool.cc.o
[ 32%] Building CXX object CMakeFiles/rocksdb.dir/tools/io_tracer_parser_tool.cc.o
[ 32%] Building CXX object CMakeFiles/rocksdb.dir/tools/ldb_cmd.cc.o
[ 32%] Building CXX object CMakeFiles/rocksdb.dir/tools/ldb_tool.cc.o
[ 32%] Building CXX object CMakeFiles/rocksdb.dir/tools/sst_dump_tool.cc.o
[ 32%] Building CXX object CMakeFiles/rocksdb.dir/tools/trace_analyzer_tool.cc.o
[ 32%] Building CXX object CMakeFiles/rocksdb.dir/trace_replay/block_cache_tracer.cc.o
[ 33%] Building CXX object CMakeFiles/rocksdb.dir/trace_replay/io_tracer.cc.o
[ 33%] Building CXX object CMakeFiles/rocksdb.dir/trace_replay/trace_record_handler.cc.o
[ 33%] Building CXX object CMakeFiles/rocksdb.dir/trace_replay/trace_record_result.cc.o
[ 33%] Building CXX object CMakeFiles/rocksdb.dir/trace_replay/trace_record.cc.o
[ 33%] Building CXX object CMakeFiles/rocksdb.dir/trace_replay/trace_replay.cc.o
[ 33%] Building CXX object CMakeFiles/rocksdb.dir/util/async_file_reader.cc.o
[ 33%] Building CXX object CMakeFiles/rocksdb.dir/util/cleanable.cc.o
[ 34%] Building CXX object CMakeFiles/rocksdb.dir/util/coding.cc.o
[ 34%] Building CXX object CMakeFiles/rocksdb.dir/util/compaction_job_stats_impl.cc.o
[ 34%] Building CXX object CMakeFiles/rocksdb.dir/util/comparator.cc.o
[ 34%] Building CXX object CMakeFiles/rocksdb.dir/util/compression.cc.o
[ 34%] Building CXX object CMakeFiles/rocksdb.dir/util/compression_context_cache.cc.o
[ 34%] Building CXX object CMakeFiles/rocksdb.dir/util/concurrent_task_limiter_impl.cc.o
[ 34%] Building CXX object CMakeFiles/rocksdb.dir/util/crc32c.cc.o
[ 35%] Building CXX object CMakeFiles/rocksdb.dir/util/data_structure.cc.o
[ 35%] Building CXX object CMakeFiles/rocksdb.dir/util/dynamic_bloom.cc.o
[ 35%] Building CXX object CMakeFiles/rocksdb.dir/util/hash.cc.o
[ 35%] Building CXX object CMakeFiles/rocksdb.dir/util/murmurhash.cc.o
[ 35%] Building CXX object CMakeFiles/rocksdb.dir/util/random.cc.o
[ 35%] Building CXX object CMakeFiles/rocksdb.dir/util/rate_limiter.cc.o
[ 36%] Building CXX object CMakeFiles/rocksdb.dir/util/ribbon_config.cc.o
[ 36%] Building CXX object CMakeFiles/rocksdb.dir/util/slice.cc.o
[ 36%] Building CXX object CMakeFiles/rocksdb.dir/util/file_checksum_helper.cc.o
[ 36%] Building CXX object CMakeFiles/rocksdb.dir/util/status.cc.o
[ 36%] Building CXX object CMakeFiles/rocksdb.dir/util/stderr_logger.cc.o
[ 36%] Building CXX object CMakeFiles/rocksdb.dir/util/string_util.cc.o
/build/src/external/rocksdb/util/string_util.cc: In function 'std::string rocksdb::NumberToHumanString(int64_t)':
/build/src/external/rocksdb/util/string_util.cc:121:32: error: '%li' directive output may be truncated writing between 1 and 20 bytes into a region of size 19 [-Werror=format-truncation=]
  121 |     snprintf(buf, sizeof(buf), "%" PRIi64, num);
      |                                ^
/build/src/external/rocksdb/util/string_util.cc:121:32: note: directive argument in the range [-9223372036854775808, 9999]
In file included from /nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/stdio.h:970,
                 from /nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/include/c++/14.3.0/cstdio:42,
                 from /nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/include/c++/14.3.0/ext/string_conversions.h:45,
                 from /nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/include/c++/14.3.0/bits/basic_string.h:4154,
                 from /nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/include/c++/14.3.0/string:54,
                 from /nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/include/c++/14.3.0/bits/locale_classes.h:40,
                 from /nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/include/c++/14.3.0/bits/ios_base.h:41,
                 from /nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/include/c++/14.3.0/ios:44,
                 from /nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/include/c++/14.3.0/istream:40,
                 from /nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-14.3.0/include/c++/14.3.0/sstream:40,
                 from /build/src/external/rocksdb/util/string_util.h:10,
                 from /build/src/external/rocksdb/util/string_util.cc:6:
In function 'int snprintf(char*, size_t, const char*, ...)',
    inlined from 'std::string rocksdb::NumberToHumanString(int64_t)' at /build/src/external/rocksdb/util/string_util.cc:121:13:
/nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/bits/stdio2.h:68:35: note: '__builtin___snprintf_chk' output between 2 and 21 bytes into a destination of size 19
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
make[3]: *** [CMakeFiles/rocksdb.dir/build.make:3467: CMakeFiles/rocksdb.dir/util/string_util.cc.o] Error 1
make[2]: *** [CMakeFiles/Makefile2:116: CMakeFiles/rocksdb.dir/all] Error 2
make[1]: *** [Makefile:136: all] Error 2
make[1]: Leaving directory '/build/src/external/rocksdb/build'
make: *** [Makefile:1076: external/rocksdb/build/librocksdb.so] Error 2
make: Leaving directory '/build/src'
```
