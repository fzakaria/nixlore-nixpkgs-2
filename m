From: "cbondurant" <cbondurant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to Build Qt5 Project
Date: Tue, 11 May 2021 20:44:54 +0000
Message-ID: <122444.c839150951@nixpkgs.nixlore.dev>
In-Reply-To: <122444@nixpkgs.nixlore.dev>
References: <122444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122444#issuecomment-839150951
X-GitHub-Login: cbondurant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full reproduction steps:

- Create the following `CMakeLists.txt` in an empty folder
```
cmake_minimum_required(VERSION 3.18.0)

project(QTest VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

if(CMAKE_VERISON VERSION_LESS "3.7.0")
	set(CMAKE_INCLUDE_CURRENT_DIR ON)
endif()

find_package(Qt5Core REQUIRED)
find_package(Qt5Gui REQUIRED)

add_executable(QTest
	main.cpp
)
target_link_libraries(QTest  Qt::Core Qt::Gui)
```
- Create the following minimal Qt file `main.cpp`
```
#include <QApplication>

int main (int argc, char **argv){
	QApplication a(argc, argv);
	return a.exec();
}
```
- Enter development shell with `nix-shell -p cmake qt5Full cmake gnumake`
- `mkdir build; cmake ..`
At this point, the build should error with the previously mentioned error
