From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] webkitgtk: Fix Darwin issues
Date: Sun, 27 Jun 2021 10:35:52 +0000
Message-ID: <126101.c869139796@nixpkgs.nixlore.dev>
In-Reply-To: <126101@nixpkgs.nixlore.dev>
References: <126101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126101#issuecomment-869139796
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a little heads-up, upcoming releases of WebKitGTK may not build due to it requiring the macOS SDK 10.15 or later. Here's what I've got trying to build the latest code from the `main` branch:
```
../../Source/WTF/wtf/FileSystem.cpp:57:25: error: 'path' is unavailable: introduced in macOS 10.15
static std::filesystem::path toStdFileSystemPath(StringView path)
                        ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:738:24: note: 'path' has been explicitly marked unavailable here
class _LIBCPP_TYPE_VIS path {
                       ^
../../Source/WTF/wtf/FileSystem.cpp:59:29: error: 'u8path<const char *>' is unavailable: introduced in macOS 10.15
    return std::filesystem::u8path(path.utf8().data());
                            ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:1199:5: note: 'u8path<const char *>' has been explicitly marked unavailable here
    u8path(const _Source& __s) {
    ^
../../Source/WTF/wtf/FileSystem.cpp:59:12: error: '~path' is unavailable: introduced in macOS 10.15
    return std::filesystem::u8path(path.utf8().data());
           ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:790:3: note: '~path' has been explicitly marked unavailable here
  ~path() = default;
  ^
../../Source/WTF/wtf/FileSystem.cpp:62:60: error: 'path' is unavailable: introduced in macOS 10.15
static String fromStdFileSystemPath(const std::filesystem::path& path)
                                                           ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:738:24: note: 'path' has been explicitly marked unavailable here
class _LIBCPP_TYPE_VIS path {
                       ^
../../Source/WTF/wtf/FileSystem.cpp:64:34: error: 'u8string' is unavailable: introduced in macOS 10.15
    return String::fromUTF8(path.u8string().c_str());
                                 ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:1002:41: note: 'u8string' has been explicitly marked unavailable here
  _LIBCPP_INLINE_VISIBILITY std::string u8string() const { return __pn_; }
                                        ^
../../Source/WTF/wtf/FileSystem.cpp:522:19: error: '~path' is unavailable: introduced in macOS 10.15
    auto fsPath = toStdFileSystemPath(path);
                  ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:790:3: note: '~path' has been explicitly marked unavailable here
  ~path() = default;
  ^
../../Source/WTF/wtf/FileSystem.cpp:522:10: error: '~path' is unavailable: introduced in macOS 10.15
    auto fsPath = toStdFileSystemPath(path);
         ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:790:3: note: '~path' has been explicitly marked unavailable here
  ~path() = default;
  ^
../../Source/WTF/wtf/FileSystem.cpp:524:40: error: 'symlink_status' is unavailable: introduced in macOS 10.15
    auto fileStatus = std::filesystem::symlink_status(fsPath, ec);
                                       ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:1922:1: note: 'symlink_status' has been explicitly marked unavailable here
symlink_status(const path& __p, error_code& __ec) noexcept {
^
../../Source/WTF/wtf/FileSystem.cpp:524:23: error: '~file_status' is unavailable: introduced in macOS 10.15
    auto fileStatus = std::filesystem::symlink_status(fsPath, ec);
                      ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:504:3: note: '~file_status' has been explicitly marked unavailable here
  ~file_status() {}
  ^
../../Source/WTF/wtf/FileSystem.cpp:524:10: error: '~file_status' is unavailable: introduced in macOS 10.15
    auto fileStatus = std::filesystem::symlink_status(fsPath, ec);
         ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:504:3: note: '~file_status' has been explicitly marked unavailable here
  ~file_status() {}
  ^
../../Source/WTF/wtf/FileSystem.cpp:525:26: error: 'type' is unavailable: introduced in macOS 10.15
    if (ec || fileStatus.type() != std::filesystem::file_type::directory)
                         ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:511:13: note: 'type' has been explicitly marked unavailable here
  file_type type() const noexcept { return __ft_; }
            ^
../../Source/WTF/wtf/FileSystem.cpp:544:29: error: 'remove' is unavailable: introduced in macOS 10.15
    return std::filesystem::remove(fsPath, ec);
                            ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:1865:39: note: 'remove' has been explicitly marked unavailable here
inline _LIBCPP_INLINE_VISIBILITY bool remove(const path& __p,
                                      ^
../../Source/WTF/wtf/FileSystem.cpp:549:22: error: '~path' is unavailable: introduced in macOS 10.15
    auto fsOldPath = toStdFileSystemPath(oldPath);
                     ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:790:3: note: '~path' has been explicitly marked unavailable here
  ~path() = default;
  ^
../../Source/WTF/wtf/FileSystem.cpp:549:10: error: '~path' is unavailable: introduced in macOS 10.15
    auto fsOldPath = toStdFileSystemPath(oldPath);
         ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:790:3: note: '~path' has been explicitly marked unavailable here
  ~path() = default;
  ^
../../Source/WTF/wtf/FileSystem.cpp:550:22: error: '~path' is unavailable: introduced in macOS 10.15
    auto fsNewPath = toStdFileSystemPath(newPath);
                     ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:790:3: note: '~path' has been explicitly marked unavailable here
  ~path() = default;
  ^
../../Source/WTF/wtf/FileSystem.cpp:550:10: error: '~path' is unavailable: introduced in macOS 10.15
    auto fsNewPath = toStdFileSystemPath(newPath);
         ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:790:3: note: '~path' has been explicitly marked unavailable here
  ~path() = default;
  ^
../../Source/WTF/wtf/FileSystem.cpp:553:22: error: 'rename' is unavailable: introduced in macOS 10.15
    std::filesystem::rename(fsOldPath, fsNewPath, ec);
                     ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:1885:1: note: 'rename' has been explicitly marked unavailable here
rename(const path& __from, const path& __to, error_code& __ec) noexcept {
^
../../Source/WTF/wtf/FileSystem.cpp:559:99: error: 'operator|' is unavailable: introduced in macOS 10.15
    std::filesystem::copy(fsOldPath, fsNewPath, std::filesystem::copy_options::overwrite_existing | std::filesystem::copy_options::recursive, ec);
                                                                                                  ^
/nix/store/iyrvhwdbgkixlfvwhw0kykfna2s5v3kk-libcxx-9.0.1-dev/include/c++/v1/filesystem:409:31: note: 'operator|' has been explicitly marked unavailable here
inline constexpr copy_options operator|(copy_options _LHS, copy_options _RHS) {
                              ^
../../Source/WTF/wtf/FileSystem.cpp:559:22: error: 'copy' is unavailable: introduced in macOS 10.15
    std::filesystem::copy(fsOldPath, fsNewPath, std::filesystem::copy_options::overwrite_existing | std::filesystem::copy_options::recursive, ec);
                     ^
```
