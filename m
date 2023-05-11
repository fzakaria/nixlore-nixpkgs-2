From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protobuf 3.21.12 fails to build
Date: Thu, 11 May 2023 03:53:50 +0000
Message-ID: <231215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231215
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
protobuf 3.21.12 fails to build on staging-next. Btw, there is 3.22.4 available on gh.

### Steps To Reproduce

nix log /nix/store/a0hi9pk42dd0ldj7h2k6qcxqyzq7vdsp-protobuf-3.21.12.drv

```
[ 12%] Building CXX object CMakeFiles/libprotobuf-lite.dir/build/source/src/google/protobuf/stubs/status.cc.o                                                                                                                                  
[ 12%] Building CXX object CMakeFiles/libprotobuf-lite.dir/build/source/src/google/protobuf/stubs/statusor.cc.o                                                                                                                                
[ 12%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/stubs/status.cc.o                                                                                                                                       
[ 13%] Building CXX object CMakeFiles/libprotobuf-lite.dir/build/source/src/google/protobuf/stubs/stringpiece.cc.o                                                                                                                             
[ 13%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/stubs/statusor.cc.o                                                                                                                                     
[ 13%] Building CXX object CMakeFiles/libprotobuf-lite.dir/build/source/src/google/protobuf/stubs/stringprintf.cc.o                                                                                                                            
[ 13%] Building CXX object CMakeFiles/libprotobuf-lite.dir/build/source/src/google/protobuf/stubs/structurally_valid.cc.o                                                                                                                      
[ 13%] Building CXX object CMakeFiles/libprotobuf-lite.dir/build/source/src/google/protobuf/stubs/strutil.cc.o                                                                                                                                 
[ 13%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/stubs/stringpiece.cc.o                                                                                                                                  
[ 14%] Building CXX object CMakeFiles/libprotobuf-lite.dir/build/source/src/google/protobuf/stubs/time.cc.o                                                                                                                                    
[ 15%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/stubs/stringprintf.cc.o                                                                                                                                 
[ 15%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/stubs/structurally_valid.cc.o                                                                                                                           
In file included from /build/source/third_party/googletest/googlemock/include/gmock/internal/gmock-port.h:57,                                                                                                                                  
                 from /build/source/third_party/googletest/googlemock/include/gmock/internal/gmock-internal-utils.h:49,                                                                                                                        
                 from /build/source/third_party/googletest/googlemock/include/gmock/gmock-actions.h:145,                                                                                                                                       
                 from /build/source/third_party/googletest/googlemock/include/gmock/gmock.h:56,                                                                                                                                                
                 from /build/source/third_party/googletest/googlemock/src/gmock-all.cc:39:                                                                                                                                                     
/build/source/third_party/googletest/googletest/include/gtest/internal/gtest-port.h:270:2: error: #error C++ versions less than C++14 are not supported.                                                                                       
  270 | #error C++ versions less than C++14 are not supported.                                                                                                                                                                                 
      |  ^~~~~                                                                                                                                                                                                                                 
In file included from /build/source/third_party/googletest/googletest/include/gtest/gtest-message.h:57,                                                                                                                                        
                 from /build/source/third_party/googletest/googletest/include/gtest/gtest-assertion-result.h:46,                                                                                                                               
                 from /build/source/third_party/googletest/googletest/include/gtest/gtest.h:64,                                                                                                                                                
                 from /build/source/third_party/googletest/googletest/src/gtest-all.cc:38:                                                                                                                                                     
/build/source/third_party/googletest/googletest/include/gtest/internal/gtest-port.h:270:2: error: #error C++ versions less than C++14 are not supported.                                                                                       
  270 | #error C++ versions less than C++14 are not supported.                                                                                                                                                                                 
      |  ^~~~~                                                                                                                                                                                                                                 
[ 15%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/stubs/strutil.cc.o                                                                                                                                      
[ 15%] Building CXX object CMakeFiles/libprotobuf-lite.dir/build/source/src/google/protobuf/wire_format_lite.cc.o                                                                                                                              
[ 15%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/stubs/time.cc.o                                                                                                                                         
[ 16%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/wire_format_lite.cc.o                                                                                                                                   
[ 16%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/any.cc.o                                                                                                                                                
[ 16%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/compiler/parser.cc.o                                                                                                                                    
[ 16%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/any.pb.cc.o                                                                                                                                             
[ 16%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/api.pb.cc.o                                                                                                                                             
[ 17%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/compiler/importer.cc.o                                                                                                                                  
[ 17%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/descriptor.cc.o                                                                                                                                         
[ 17%] Building CXX object CMakeFiles/libprotobuf.dir/build/source/src/google/protobuf/descriptor.pb.cc.o                                                                                                                                      

```

I believe this is due to gtest updates.

thnx,
evrim.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231215
